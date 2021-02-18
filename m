From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Thu, 18 Feb 2021 02:55:09 +0000
Message-ID: <113362.rc578092055@nixpkgs.nixlore.dev>
In-Reply-To: <113362.patch.ac87ecd581a8@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev> <113362.patch.ac87ecd581a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#discussion_r578092055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  outputs = [
> +    "out"
> +    "man"
> +  ];

```suggestion
  outputs = [ "out" "man" ];
```
