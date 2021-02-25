From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Thu, 25 Feb 2021 14:34:45 +0000
Message-ID: <114031.c785939270@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-785939270
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, when I wrote my own derivation for this new Alpha, I had to change `wxGTK` to `wxGTK31` since I got an error that only wxWidgets >= 3.0 was supported, but apparently it is working with v2.8 for you?

I was able to get the game started. I did not test much further than that. Do you get a compilation error ?

> Finally, is it a good idea to remove the patch for the minor version check? From what I understand, that would mean that any update of `spidermonkey_78` to a version != 78.6 would break the 0 A.D. build.

I have something prepared for that.
