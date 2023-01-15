From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pynrrd: unbreak
Date: Sun, 15 Jan 2023 07:04:17 +0000
Message-ID: <205731.rc1070518973@nixpkgs.nixlore.dev>
In-Reply-To: <205731.patch.f253a116935b@nixpkgs.nixlore.dev>
References: <205731@nixpkgs.nixlore.dev> <205731.patch.f253a116935b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205731#discussion_r1070518973
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "2.4.1";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ramonhagenaars";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
