From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Thu, 12 May 2022 13:56:04 +0000
Message-ID: <169682.rc871413923@nixpkgs.nixlore.dev>
In-Reply-To: <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r871413923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Yubico";
> +    repo = "yubihsm-connector";
> +    rev = version;
> +    sha256 = "FQ64tSZN55QpXjMZITzlWOPTKSgnoCpkRngQUQHVavc=";
> +  };
> +  vendorSha256 = "kVBzdJk/1LvjdUtLqHAw9ZxDfCo3mBWVMYG/nQXpDrk=";

```suggestion
  };

  vendorSha256 = "kVBzdJk/1LvjdUtLqHAw9ZxDfCo3mBWVMYG/nQXpDrk=";
```
