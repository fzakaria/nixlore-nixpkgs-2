From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cm-rgb: add pysensors and lm_sensors
Date: Sun, 21 Feb 2021 22:42:45 +0000
Message-ID: <113700.rc579877884@nixpkgs.nixlore.dev>
In-Reply-To: <113700.rc579341237@nixpkgs.nixlore.dev>
References: <113700@nixpkgs.nixlore.dev> <113700.rc579341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113700#discussion_r579877884
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/cm-rgb/default.nix b/pkgs/tools/system/cm-rgb/default.nix
> @@ -32,8 +34,10 @@ buildPythonApplication rec {
>    propagatedBuildInputs = [
>      click
>      hidapi
> +    lm_sensors
>      psutil
>      pygobject3
> +    pysensors

I've just checked the source. I agree `PySensors` is not required. I just looked at the docs and assumed I need the dependence and never tested it without.

I've opened an [issue](https://github.com/gfduszynski/cm-rgb/issues/57) to be sure.
