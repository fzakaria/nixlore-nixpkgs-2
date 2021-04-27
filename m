From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 17:27:19 +0000
Message-ID: <120588.rc621437559@nixpkgs.nixlore.dev>
In-Reply-To: <120588.rc621210311@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.rc621210311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621437559
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,
>    clangStdenv,
>    fetchFromGitHub,

Could we leave style nitpickings on portions I didn't even really touch out of this? Thanks.

If you want to "fix" code style (we don't even have a style guide) feel free to make PRs specific to that purpose (I'd genuinely like that!) but please don't ask me to do that for you in PRs which are not.  
I get it, style is important. I try to "fix" sections which I perceive as not conforming to the "norms" when there's a good opportunity (i.e. I'm reworking it in large parts anyways) but you cannot expect people to go out of their way to do that sort of thing where it wouldn't be necessary.

I didn't open ethminer's default.nix and said to myself "Boy golly, I'm going to fix this file's styling!", I opened it to make a functional change with actual value to users.

As a contributor, I see such reviews as entirely unnecessary and even discouraging.
