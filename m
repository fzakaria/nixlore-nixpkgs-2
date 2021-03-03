From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Wed, 03 Mar 2021 19:52:02 +0000
Message-ID: <115012.rc586732564@nixpkgs.nixlore.dev>
In-Reply-To: <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.patch.a1aa6bd250e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r586732564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +    "sysconfdir=\${out}/etc/ssh"
> +  ];
> +
> +  meta = {
> +    description = "An implementation of the SSH protocol${extraDesc}";
> +    homepage = "https://www.openssh.com/";
> +    changelog = "https://www.openssh.com/releasenotes.html";
> +    license = lib.licenses.bsd2;

```suggestion
    license = licenses.bsd2;
```
