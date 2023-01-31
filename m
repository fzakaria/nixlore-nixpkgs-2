From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 18:20:37 +0000
Message-ID: <213256.rc1092320150@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091802618@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091802618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1092320150
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-generate-config.8 b/nixos/doc/manual/manpages/nixos-generate-config.8
> @@ -0,0 +1,169 @@
> [...]
> +configuration modules. For example, if you created and mounted the target file
> +systems on
> +.Pa /mnt
> +and
> +.Pa /mnt/boot Ns
> +, you would run:
> +.Bd -literal -offset indent
> +$ </prompt>nixos-generate-config --root /mnt

we had started with that, but `Dl` (and `D1` too) don't produce a leading vertical space. it just looks very odd like that, and adding an explicit vertical space just for `Dl` felt like we should use `Bd` instead.
