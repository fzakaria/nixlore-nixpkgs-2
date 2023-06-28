From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sregex: init at 0.0.1
Date: Wed, 28 Jun 2023 08:01:52 +0000
Message-ID: <240100.rc1244840529@nixpkgs.nixlore.dev>
In-Reply-To: <240100.patch.202e90dccd88@nixpkgs.nixlore.dev>
References: <240100@nixpkgs.nixlore.dev> <240100.patch.202e90dccd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240100#discussion_r1244840529
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sregex/default.nix b/pkgs/development/libraries/sregex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "sregex";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "openresty";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-HZ9O/3BQHHrTVLLlU0o1fLHxyRSesBhreT3IdGHnNsg=";

```suggestion
    hash = "sha256-HZ9O/3BQHHrTVLLlU0o1fLHxyRSesBhreT3IdGHnNsg=";
```
