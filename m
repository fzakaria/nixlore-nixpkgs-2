From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 8.4p1 -> 8.8p1
Date: Tue, 04 Jan 2022 18:35:33 +0000
Message-ID: <153475.rc778303447@nixpkgs.nixlore.dev>
In-Reply-To: <153475.rc778266326@nixpkgs.nixlore.dev>
References: <153475@nixpkgs.nixlore.dev> <153475.rc778266326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153475#discussion_r778303447
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -19,29 +19,24 @@ in
> [...]
>  
>      extraPatches = [
> -      ./ssh-keysign-8.4.patch
> +      ./ssh-keysign-8.5.patch
>  
> -      # See https://github.com/openssh/openssh-portable/pull/206
> -      ./ssh-copy-id-fix-eof.patch
> +      ./ssh-hpn.patch

> couldn't this be made a `fetchPatch`

I never used `fetchPatch`. Updated to use it.

The original patch is from [FreeBSD ports](https://cgit.freebsd.org/ports/log/security/openssh-portable/files/extra-patch-hpn). I just adjusted it for `-p1` application.

Let me know if you need any more changes.

Thanks!
