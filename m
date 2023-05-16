From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] outline: 0.68.1 -> 0.69.2
Date: Tue, 16 May 2023 22:28:57 +0000
Message-ID: <232235.c1550439120@nixpkgs.nixlore.dev>
In-Reply-To: <232235@nixpkgs.nixlore.dev>
References: <232235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232235#issuecomment-1550439120
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, automatic migrations don't need any instructions (they are automatic)

Yes, but the thing about stabilization is that automatic migrations are usually not automatic in their failure modes. :) (we had the situation with multiple other Node.js software such as Hedgedocs — deleting all data at migration time).

> and a warning on 0.69.0 release points towards rolling latest users who use non-extensively tested versions

Which our users will not really see because `outline` does not really make any use of `stateVersion`.

As said, this PR is too close to the release window, breaking changes were restricted since a while (according to the release schedule calendar), and maybe Outline does not use 0.x versioning like this, but this is a major version bump technically.

Feel free to convince me it has to be merged before we will branch-off (in 5 days) or convince to backport it after release.
