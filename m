From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Fri, 22 Apr 2022 09:42:05 +0000
Message-ID: <169645.rc855996730@nixpkgs.nixlore.dev>
In-Reply-To: <169645.patch.40733622e731@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.patch.40733622e731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r855996730
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-DWITHOUT_MANPAGES=1"
> +  ];
> +
> +  meta = with lib; {
> +    description = "yubihsm-shell and libyubihsm";
> +    homepage = "https://github.com/Yubico/yubihsm-shell";
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    license = licenses.apsl20;

```suggestion
    license = licenses.asl20;
```

`apsl20` is "Apple Public Source License 2.0"
