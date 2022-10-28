From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice: darwin support
Date: Fri, 28 Oct 2022 11:27:08 +0000
Message-ID: <198257.rc1007960314@nixpkgs.nixlore.dev>
In-Reply-To: <198257.patch.f732634150eb@nixpkgs.nixlore.dev>
References: <198257@nixpkgs.nixlore.dev> <198257.patch.f732634150eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198257#discussion_r1007960314
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/remove-rt-on-darwin.patch b/pkgs/development/libraries/spice/remove-rt-on-darwin.patch
> @@ -0,0 +1,18 @@
> [...]
> +   endforeach
> +-else
> ++elif host_machine.system() == 'windows'
> +   foreach dep : ['ws2_32', 'shlwapi']
> +     spice_server_deps += compiler.find_library(dep)
> +   endforeach
> +
> +Diff finished.  Sun Oct 16 06:09:35 2022

https://gitlab.freedesktop.org/spice/spice/-/issues/74
