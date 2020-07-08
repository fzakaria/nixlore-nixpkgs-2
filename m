From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stuffbin: init at 1.1.0
Date: Wed, 08 Jul 2020 00:00:41 +0000
Message-ID: <92550.rc451208658@nixpkgs.nixlore.dev>
In-Reply-To: <92550.patch.bef599f0db71@nixpkgs.nixlore.dev>
References: <92550@nixpkgs.nixlore.dev> <92550.patch.bef599f0db71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92550#discussion_r451208658
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stuffbin/default.nix b/pkgs/development/tools/stuffbin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/knadh/stuffbin";
> +    description = "Compress and embed static files and assets into Go binaries and access them with a virtual file system in production";
> +    maintainers = with maintainers; [ RaghavSood ];
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```

It's already provided.
