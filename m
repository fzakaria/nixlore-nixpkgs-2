From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Sun, 16 Jul 2023 13:22:29 +0000
Message-ID: <243787.rc1264683951@nixpkgs.nixlore.dev>
In-Reply-To: <243787.rc1264661156@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.rc1264661156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1264683951
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -16,7 +16,14 @@ python39.pkgs.buildPythonApplication {
>  
>    propagatedBuildInputs = with python39.pkgs; [
>      cx_Freeze
> -    wxPython_4_2
> +    (wxPython_4_2.overrideAttrs (args: rec {

done in https://github.com/NixOS/nixpkgs/pull/243787/commits/f0c012c72817f91d500e5d307fc66c5d5a649957
