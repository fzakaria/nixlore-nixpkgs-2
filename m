From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmeter: 5.1.1 > 5.4
Date: Mon, 18 Jan 2021 04:03:49 +0000
Message-ID: <109498.rc559305919@nixpkgs.nixlore.dev>
In-Reply-To: <109498.rc558833605@nixpkgs.nixlore.dev>
References: <109498@nixpkgs.nixlore.dev> <109498.rc558833605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109498#discussion_r559305919
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jmeter/default.nix b/pkgs/applications/networking/jmeter/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/jmeter.sh --set JAVA_HOME "${jre}"
>    '';
>  
> -  doInstallCheck = true;
> +  doInstallCheck = false;

Done.
