From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flynt: init at 0.66
Date: Thu, 09 Sep 2021 14:30:19 +0000
Message-ID: <137177.rc705401402@nixpkgs.nixlore.dev>
In-Reply-To: <137177.patch.737d0bc119a0@nixpkgs.nixlore.dev>
References: <137177@nixpkgs.nixlore.dev> <137177.patch.737d0bc119a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137177#discussion_r705401402
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flynt/default.nix b/pkgs/development/python-modules/flynt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.66";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "ikamensh";
> +    repo = "flynt";
> +    rev = "v${version}";

```suggestion
    rev = version;
```
