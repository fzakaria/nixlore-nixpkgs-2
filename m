From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 03:41:19 +0000
Message-ID: <152069.rc795322869@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.929f49904548@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.929f49904548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795322869
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafdav/default.nix b/pkgs/servers/seafdav/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    six
> +    lxml
> +    sqlalchemy
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/haiwen/seafdav";
> +    description = "the WebDAV server for seafile";

```suggestion
    description = "WebDAV server for seafile";
```
