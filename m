From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 18 Oct 2023 00:16:21 +0000
Message-ID: <256230.rc1362949606@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362649371@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362649371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362949606
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +        p = p.readlink()
> +        out.append(p)
> +    return out
> +
> +
> +def entrypoint():
> +    if __name__ != "__main__":
> +        return

resolving this and switching convo to https://github.com/NixOS/nixpkgs/pull/256230/files#r1362949109
