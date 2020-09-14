From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdvlk: 2020.Q3.4 -> 2020.Q3.5 and add 32-bit build
Date: Mon, 14 Sep 2020 13:22:11 +0000
Message-ID: <97976.rc487907296@nixpkgs.nixlore.dev>
In-Reply-To: <97976.rc487886918@nixpkgs.nixlore.dev>
References: <97976@nixpkgs.nixlore.dev> <97976.rc487886918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97976#discussion_r487907296
X-GitHub-Login: Flakebi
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

Ah, I didn’t know there was a 32-bit option too. Seems to work fine, 32-bit vkcube chose radv for me though 32-bit vulkaninfo showed both, radv and amdvlk.
