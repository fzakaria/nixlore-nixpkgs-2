From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u9fs: 20110513 -> unstable-2020-11-21
Date: Sun, 22 Nov 2020 17:17:25 +0000
Message-ID: <104576.rc528364946@nixpkgs.nixlore.dev>
In-Reply-To: <104576.patch.a85d7edd489c@nixpkgs.nixlore.dev>
References: <104576@nixpkgs.nixlore.dev> <104576.patch.a85d7edd489c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104576#discussion_r528364946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/u9fs/default.nix b/pkgs/servers/u9fs/default.nix
> @@ -1,24 +1,26 @@
> [...]
> -      maintainers = [ maintainers.ehmry ];
> -      platforms = platforms.unix;
> -    };
> +  meta = with stdenv.lib; {
> +    description = "Serve 9P from Unix";
> +    homepage = "http://plan9.bell-labs.com/magic/man2html/4/u9fs";
> +    license = licenses.free;
> +    maintainers = [ maintainers.ehmry ];

```suggestion
    maintainers = with maintainers; [ ehmry ];
```
