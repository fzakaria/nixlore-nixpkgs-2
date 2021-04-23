From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bloomrpc: init at 1.5.3
Date: Fri, 23 Apr 2021 04:22:52 +0000
Message-ID: <120292.rc618928409@nixpkgs.nixlore.dev>
In-Reply-To: <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev> <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292#discussion_r618928409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    homepage = "https://github.com/uw-labs/bloomrpc";
> +    description = "GUI Client for GRPC Services";
> +    license = licenses.lgpl3Only;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ Mdsp9070 ];
> +  };
> +
> +}

```suggestion
  };
}
```
