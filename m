From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Tue, 01 Feb 2022 22:06:59 +0000
Message-ID: <153228.rc797075261@nixpkgs.nixlore.dev>
In-Reply-To: <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r797075261
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pname = "doublecmd";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "doublecmd";
> +    repo = "doublecmd";
> +    rev = "v${version}";
> +    sha256 = "sha256-nX5EZekYF9saM0QaN9caCnsRDIqPYNX/BNu6Bb5lDYQ=";

```suggestion
    sha256 = "sha256-DVEFflk+gEcqWbAvCri4v1O3oOOXUMBYFKRifDpX1y4=";
```
