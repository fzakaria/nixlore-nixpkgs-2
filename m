From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-telnet: init at 0.4.4
Date: Sat, 09 Sep 2023 14:12:02 +0000
Message-ID: <241923.rc1320574779@nixpkgs.nixlore.dev>
In-Reply-To: <241923.patch.aa8b852f9beb@nixpkgs.nixlore.dev>
References: <241923@nixpkgs.nixlore.dev> <241923.patch.aa8b852f9beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241923#discussion_r1320574779
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mac-telnet/default.nix b/pkgs/tools/networking/mac-telnet/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postPatch
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    rm -rf $out/sbin

Why is this needed? Upstream creates an empty directory?
