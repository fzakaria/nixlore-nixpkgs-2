From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: add upstreams examples
Date: Mon, 12 Apr 2021 19:30:28 +0000
Message-ID: <118447.rc611898405@nixpkgs.nixlore.dev>
In-Reply-To: <118447.patch.ac76a05500e0@nixpkgs.nixlore.dev>
References: <118447@nixpkgs.nixlore.dev> <118447.patch.ac76a05500e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118447#discussion_r611898405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -676,6 +677,14 @@ in
> [...]
> +        example = literalExample ''
> +          "backend_server" = {
> +            servers = { "127.0.0.1:8000" = {}; };
> +            extraConfig = ''
> +              keepalive 16;
> +            '';
> +          };
> +        ''

```suggestion
        example = literalExample ''
          "backend_server" = {
            servers = { "127.0.0.1:8000" = {}; };
            extraConfig = ''
              keepalive 16;
            '';
          };
        '';
```
