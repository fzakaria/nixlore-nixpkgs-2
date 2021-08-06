From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hostess 0.5.2
Date: Fri, 06 Aug 2021 13:42:01 +0000
Message-ID: <132894.rc684245161@nixpkgs.nixlore.dev>
In-Reply-To: <132894.patch.9a1fc1bc9e99@nixpkgs.nixlore.dev>
References: <132894@nixpkgs.nixlore.dev> <132894.patch.9a1fc1bc9e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132894#discussion_r684245161
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hostess/default.nix b/pkgs/development/tools/hostess/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  subPackages = ["."];
> +
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  meta = with lib; {
> +    description = "An idempotent command-line utility for managing your /etc/hosts* file.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ "edlimerkaj" ];

```suggestion
    maintainers = with maintainers; [ edlimerkaj ];
```

Also, will be great to add `homepage` information here.
