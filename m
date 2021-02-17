From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap-unfree: init at 7.91
Date: Wed, 17 Feb 2021 11:14:00 +0000
Message-ID: <113381.rc577526631@nixpkgs.nixlore.dev>
In-Reply-To: <113381.patch.30e6a35c8153@nixpkgs.nixlore.dev>
References: <113381@nixpkgs.nixlore.dev> <113381.patch.30e6a35c8153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113381#discussion_r577526631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap-unfree/default.nix b/pkgs/tools/security/nmap-unfree/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open source utility for network discovery and security auditing";
> +    homepage = "http://www.nmap.org";
> +    # Nmap Public Source License Version 0.93
> +    # https://github.com/nmap/nmap/blob/master/LICENSE
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ fab ];

```suggestion
    maintainers = with maintainers; [ fab SuperSandro2000 ];
```

I am interested in that package and what to help out.
