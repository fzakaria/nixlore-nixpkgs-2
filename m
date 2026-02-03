From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Tue, 03 Feb 2026 19:15:39 +0000
Message-ID: <209545.c3843170287@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-3843170287
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good idea.

I will investigate this, and open a draft PR. I think it makes sense,
given it means Crossover don't need to make any changes on their side.

On 03.02.2026 01:57, SaltedFishes wrote:
>SaltedFishesNG left a comment (NixOS/nixpkgs#209545)
>
>I believe we should try using `pkgs.requireFile` to prompt users to manually add the license file to the nix store.
>Then provide two versions (with license and without license), or allow users to use `crossover.override { withLicense = true; }`.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-3840288895
>You are receiving this because you are subscribed to this thread.
>
>Message ID: ***@***.***>
