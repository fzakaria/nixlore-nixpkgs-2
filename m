From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinetd: init at 0.73
Date: Mon, 26 Jun 2023 08:51:54 +0000
Message-ID: <234520.rc1241846683@nixpkgs.nixlore.dev>
In-Reply-To: <234520.patch.ab5623a718f7@nixpkgs.nixlore.dev>
References: <234520@nixpkgs.nixlore.dev> <234520.patch.ab5623a718f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234520#discussion_r1241846683
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rinetd/default.nix b/pkgs/servers/rinetd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-W8PLGd3RwmBTh1kw3k8+ZfP6AzRhZORCkxZzQ9ZbPN4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];
> +
> +  preConfigure= ''

```suggestion
  preConfigure = ''
```
