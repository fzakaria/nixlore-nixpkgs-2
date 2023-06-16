From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npm-check: init at 6.0.1
Date: Fri, 16 Jun 2023 07:25:39 +0000
Message-ID: <237510.rc1231887479@nixpkgs.nixlore.dev>
In-Reply-To: <237510.patch.3d011bcfb209@nixpkgs.nixlore.dev>
References: <237510@nixpkgs.nixlore.dev> <237510.patch.3d011bcfb209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237510#discussion_r1231887479
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/npm-check/default.nix b/pkgs/development/tools/npm-check/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "npm-check";
> +  version = "6.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dylang";
> +    repo = pname;

```suggestion
    repo = "npm-check";
```
Since `repo` and `pname` are semantically different, this seems to be preferred recently.
