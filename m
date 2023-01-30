From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 1.11.3 -> 1.12.2
Date: Mon, 30 Jan 2023 22:18:57 +0000
Message-ID: <213489.rc1091228702@nixpkgs.nixlore.dev>
In-Reply-To: <213489.rc1091221755@nixpkgs.nixlore.dev>
References: <213489@nixpkgs.nixlore.dev> <213489.rc1091221755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213489#discussion_r1091228702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -255,10 +266,11 @@ python.pkgs.buildPythonApplication rec {
>        --prefix PATH : "${path}"
>    '';
>  
> -  nativeCheckInputs = with python.pkgs.pythonPackages; [
> +  nativeCheckInputs = with python.pkgs; [
> +    factory_boy

Fixup pushed.
