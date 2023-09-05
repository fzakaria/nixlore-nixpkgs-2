From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: highest rebuild count should NEVER be grayed out
Date: Tue, 05 Sep 2023 19:41:19 +0000
Message-ID: <253500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I work on stdenv a lot.  Nearly all of that work is mass-rebuild PRs.  Here's what the right column on a mass rebuild looks like:

<img src=https://github.com/NixOS/nixpkgs/assets/54836058/95263c7a-3c55-4af0-88e8-9a1e418816d3 width="300">

Very helpful.  I see this so often that I have a routine for checking it: scan for the red tags, find the largest number value in a red tag, assess that number.  Rebuilding stdenv?  Definitely a mass rebuild.  Rebuilding 5001 packages?  Definitely a mass rebuild.

Okay, let's try the same thing on this PR:

- https://github.com/NixOS/nixpkgs/pull/227900

Here's what the right column looks like:

<img src=https://github.com/NixOS/nixpkgs/assets/54836058/8f3d9114-ae6b-41f8-9efa-252a9db4afd9 width="300">

Run the algorithm again: 501 packages is not a mass rebuild in my book.  Possibly not even a "large rebuild", but if somebody else considers that to be large I won't argue with them.

I'm not a UI designer, but even so: if somebody says there is a good reason why the *most important information here is grayed out*, I will argue with them about that.  There is no good reason for that.

Could somebody with github superpowers please fix this?  I don't enjoy being called a "table flipper".

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253500
