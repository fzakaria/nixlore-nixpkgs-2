From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 16:23:18 +0000
Message-ID: <164646.rc833470342@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832267714@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832267714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833470342
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  # add profiling and a second configure phase if we build with pgo

I see, thanks. That's what I wanted to know.
