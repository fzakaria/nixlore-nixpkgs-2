From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Sat, 26 Mar 2022 10:27:51 +0000
Message-ID: <163588.rc835748416@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r835748416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = with lib; {
> +    description = "Tool for scanning Python environments for known vulnerabilities";
> +    homepage = "https://github.com/trailofbits/pip-audit";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ fab ];
> +  };
> +}
> +

```suggestion
}
```

Edit: GitHub is stupid, there is one final new line to much.
