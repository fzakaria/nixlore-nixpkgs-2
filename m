From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amber: init at 0.1.1
Date: Thu, 16 Sep 2021 18:09:19 +0000
Message-ID: <138159.rc710359211@nixpkgs.nixlore.dev>
In-Reply-To: <138159.patch.acdb55278550@nixpkgs.nixlore.dev>
References: <138159@nixpkgs.nixlore.dev> <138159.patch.acdb55278550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138159#discussion_r710359211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/amber/default.nix b/pkgs/tools/security/amber/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fpco";
> +    repo = "amber";
> +    rev = "v${version}";
> +    sha256 = "1l5c7vdi885z56nqqbm4sw9hvqk3rfzm0mgcwk5cbwjlrz7yjq4m";
> +  };
> +
> +  cargoSha256 = "sha256:0dmhlyrw6yd7p80v7anz5nrd28bcrhq27vzy605dinddvncjn13q";

```suggestion
  cargoSha256 = "0dmhlyrw6yd7p80v7anz5nrd28bcrhq27vzy605dinddvncjn13q";
```
