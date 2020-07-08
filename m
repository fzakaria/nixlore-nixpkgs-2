From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 06:35:34 +0000
Message-ID: <92657.rc451314156@nixpkgs.nixlore.dev>
In-Reply-To: <92657.patch.099fcb426d16@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.patch.099fcb426d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451314156
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1652,6 +1652,16 @@
> [...]
> +    github = "CRTified";
> +    githubId = 2440581;
> +    name = "Carl Richard Theodor Schneider";
> +    keys = [{
> +      longkeyid = "rsa4096/0x45BCC1E2709B1788";
> +      fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788";
> +    }];
> +  };

Create a separate commit with the message:

```
maintainers: add CRTified
```

That is ordered before the commit that adds the package.
