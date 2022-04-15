From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Fri, 15 Apr 2022 14:50:05 +0000
Message-ID: <99198.c1100154365@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-1100154365
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anandsuresh Have you been able to figure it out? I've bumped into just now and defining `terraform required_providers` in my `config.tf` did the trick for me, e.g.:

```
terraform {
    required_providers {
      cloudflare {
        source = "cloudflare/cloudflare"
      }
    }
  }
```
