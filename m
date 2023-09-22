From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 22 Sep 2023 22:45:25 +0000
Message-ID: <218441.rc1334867219@nixpkgs.nixlore.dev>
In-Reply-To: <218441@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1334867219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unl0kr/default.nix b/pkgs/tools/misc/unl0kr/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "unl0kr";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "cherrypicker";
> +    repo = pname;
> +    rev = version;

```suggestion
  repo = "unl0kr";
  rev = finalAttrs.version;
  fetchSubmodules = true;
```
