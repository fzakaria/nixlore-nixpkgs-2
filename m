From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Wed, 21 Apr 2021 00:57:09 +0000
Message-ID: <120010.rc617129686@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r617129686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,299 @@
> [...]
> +            default = 1000000;
> +            example = 16384;
> +            description = ''
> +              Size in bytes of the buffer used by the command socket protocol. If the message
> +              sent to sozu is too large, or the data that sozu must return is too large, the
> +              buffer will grow up to max_command_buffer_size. If the buffer is still not large
> +              enough sozu, will close the connection.
> +              Defaults to 1000000.

```suggestion
```
