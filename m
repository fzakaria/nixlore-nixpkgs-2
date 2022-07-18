From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 09:53:01 +0000
Message-ID: <181863.rc923160531@nixpkgs.nixlore.dev>
In-Reply-To: <181863.rc922881331@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.rc922881331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923160531
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "RCPTT";
> +  version = "2.5.3" ;
> +  name = "${pname}-${version}";
> +  src = fetchzip {
> +    url = "https://download.eclipse.org/rcptt/release/${version}/ide/rcptt.ide-${version}-linux.gtk.x86_64.zip";

Under https://download.eclipse.org/rcptt/release/2.5.3/ide/ I found also builds for macosx.cocoa.x86_64 and win32.win32.x86_64, but I have no idea whether they are of any use for nix.
And I only used nixOS till now under linux x86_64
