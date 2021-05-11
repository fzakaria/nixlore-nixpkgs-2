From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: init at 6.14.44-4r5870
Date: Tue, 11 May 2021 01:57:57 +0000
Message-ID: <122160.c837634133@nixpkgs.nixlore.dev>
In-Reply-To: <122160@nixpkgs.nixlore.dev>
References: <122160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122160#issuecomment-837634133
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to hear it works!

1.3GB, astonishing :(

PS7 is not too large, but mono and gtk3 make the closure nearly the same side.

On Tue, 11 May 2021, 1:08 am Alexander Krimm, ***@***.***>
wrote:

> Thank you @expipiplus1 <https://github.com/expipiplus1> for finishing
> this up and getting it to work and up to date. I agree that having a
> version with nix's own mono would be preferable, but that we can also do
> that once there is a working version available. I tried this PR with our
> scope and it seems to work nicely from what I was able to quickly test.
>
> I also checked the size of the resulting package, closure size is 1.3GB,
> 350MB of which are the actual picoscope package, of which 215MB are the
> custom mono and 136MB is the application and the different drivers.
>
> Nice to hear about the upcoming linux improvements with version 7 :-)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/122160#issuecomment-836979977>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXES5UQJGUAQRSIQEUTTNAHHHANCNFSM44MMY74Q>
> .
>
