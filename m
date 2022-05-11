From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Wed, 11 May 2022 22:50:45 +0000
Message-ID: <169682.rc870813065@nixpkgs.nixlore.dev>
In-Reply-To: <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.patch.23e2ce2dadde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r870813065
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "Yubico";
> +    repo = "yubihsm-connector";
> +    rev = version;
> +    sha256 = "sha256-FQ64tSZN55QpXjMZITzlWOPTKSgnoCpkRngQUQHVavc=";
> +  };
> +  vendorSha256 = "sha256-kVBzdJk/1LvjdUtLqHAw9ZxDfCo3mBWVMYG/nQXpDrk=";
> +
> +  patches = [ ./lockfile-fix.patch ];

Could you add a comment explaining what it fixes in the lockfile? See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md


```suggestion
  patches = [
    # ???
    ./lockfile-fix.patch
  ];
```
