From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add genofire (me)
Date: Sat, 20 Nov 2021 11:37:58 +0000
Message-ID: <146743.rc753666207@nixpkgs.nixlore.dev>
In-Reply-To: <146743.patch.110930ee32c8@nixpkgs.nixlore.dev>
References: <146743@nixpkgs.nixlore.dev> <146743.patch.110930ee32c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146743#discussion_r753666207
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4187,6 +4187,16 @@
> [...]
> +      email = "geno+dev@fireorbit.de";
> +      github = "genofire";
> +      githubId = 6905586;
> +      keys = [{
> +        longkeyid = "rsa4096/0xFC83907C125BC2BC";
> +        fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC";
> +      }];
> +  };

Ooh the indentation here is not correct, we use 2 spaces. Could you fix that?

```suggestion
  genofire = {
    name = "genofire";
    email = "geno+dev@fireorbit.de";
    github = "genofire";
    githubId = 6905586;
    keys = [{
      longkeyid = "rsa4096/0xFC83907C125BC2BC";
      fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC";
    }];
  };
```
