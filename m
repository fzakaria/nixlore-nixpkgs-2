From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: init at 1.4.5
Date: Mon, 17 Apr 2023 10:10:16 +0000
Message-ID: <224993.rc1168469851@nixpkgs.nixlore.dev>
In-Reply-To: <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
References: <224993@nixpkgs.nixlore.dev> <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224993#discussion_r1168469851
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [ "sbomnix" ];
> +
> +  meta = with lib; {
> +    description = "Generate SBOMs for nix targets";
> +    homepage = "https://github.com/tiiuae/sbomnix";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ henrirosten ];

```suggestion
    maintainers = with maintainers; [ henrirosten jk ];
```

I'd be happy to maintain this with you if you'd like
