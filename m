From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Fri, 24 Jun 2022 19:34:59 +0000
Message-ID: <177024.rc906356315@nixpkgs.nixlore.dev>
In-Reply-To: <177024.patch.bcd08d6dc188@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev> <177024.patch.bcd08d6dc188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#discussion_r906356315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast and configurable shell plugin manager";
> +    homepage = "https://github.com/rossmacarthur/sheldon";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ seqizz ];
> +    platforms = with platforms; (linux ++ darwin);

```suggestion
```
that should be the default IIRC
