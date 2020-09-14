From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdvlk: 2020.Q3.4 -> 2020.Q3.5 and add 32-bit build
Date: Mon, 14 Sep 2020 12:51:46 +0000
Message-ID: <97976.rc487886918@nixpkgs.nixlore.dev>
In-Reply-To: <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
References: <97976@nixpkgs.nixlore.dev> <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97976#discussion_r487886918
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -184,6 +184,8 @@ GPU1:
> 
>  	<programlisting><xref linkend="opt-hardware.opengl.extraPackages"/> = [
>    <package>amdvlk</package>
> +  # For the 32-bit driver
> +  <package>driversi686Linux.amdvlk</package>

This should go in `hardware.opengl.extraPackages32`, right? Or doesn't the ICD loader pick it up there?
