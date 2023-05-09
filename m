From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-mitm: move to top level
Date: Tue, 09 May 2023 09:06:45 +0000
Message-ID: <230834.rc1188352855@nixpkgs.nixlore.dev>
In-Reply-To: <230834@nixpkgs.nixlore.dev>
References: <230834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230834#discussion_r1188352855
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -1,23 +1,53 @@
> [...]
> +      });
> +    };
> +  };
> +in
> +with py.pkgs;
> +
> +buildPythonApplication rec {
> +

```suggestion
```
