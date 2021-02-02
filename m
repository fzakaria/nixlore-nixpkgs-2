From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotools: Init at 1.6
Date: Tue, 02 Feb 2021 09:46:04 +0000
Message-ID: <111632.rc568461022@nixpkgs.nixlore.dev>
In-Reply-To: <111632.rc568441995@nixpkgs.nixlore.dev>
References: <111632@nixpkgs.nixlore.dev> <111632.rc568441995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111632#discussion_r568461022
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      Provides a set of simple command line tools which allow access to
> +      hardware device registers. Supported register interfaces include PCI,
> +      IO, memory mapped IO, SMBus, CPUID, and MSR. Also included are some
> +      utilities which allow for simple arithmetic, logical, and other
> +      operations.
> +    '';
> +    homepage = "https://github.com/adurbin/iotools";
> +    license = licenses.gpl2;

COPYING says GPLv2, so I think gpl2Only
