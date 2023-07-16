From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Sun, 16 Jul 2023 10:58:37 +0000
Message-ID: <243787.rc1264661156@nixpkgs.nixlore.dev>
In-Reply-To: <243787.patch.6857e5dff352@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev> <243787.patch.6857e5dff352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#discussion_r1264661156
X-GitHub-Login: kirillrdy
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

please add a comment about why this was necessary
