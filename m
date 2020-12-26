From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hakrawler: init at 20201224-e39a514
Date: Sat, 26 Dec 2020 11:41:41 +0000
Message-ID: <107616.rc548974272@nixpkgs.nixlore.dev>
In-Reply-To: <107616.patch.93b5742b157e@nixpkgs.nixlore.dev>
References: <107616@nixpkgs.nixlore.dev> <107616.patch.93b5742b157e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107616#discussion_r548974272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hakrawler/default.nix b/pkgs/tools/security/hakrawler/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "hakrawler";
> +    inherit rev;
> +    sha256 = "0wpqfbpgnr94q5n7i4zh806k8n0phyg0ncnz43hqh4bbdh7l1y8a";
> +  };
> +
> +  vendorSha256 = "18zs2l77ds0a3wxfqcd91h269g0agnwhginrx3j6gj30dbfls8a1";
> +
> +  doCheck = true;

```suggestion
```

This is true by default.
