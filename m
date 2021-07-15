From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Thu, 15 Jul 2021 21:58:35 +0000
Message-ID: <130116.rc670832267@nixpkgs.nixlore.dev>
In-Reply-To: <130116.patch.711d674e1322@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev> <130116.patch.711d674e1322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#discussion_r670832267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -357,19 +359,19 @@ buildStdenv.mkDerivation ({
> [...]
>      inherit nspr;
>      inherit ffmpegSupport;
>      inherit gssSupport;
>      inherit execdir;
> -    inherit browserName;
> +    inherit applicationName;
>      inherit tests;
>      inherit gtk3;

I think we can condense those into one inherit.
