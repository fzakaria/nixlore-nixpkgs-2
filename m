From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etesync-web: init at 0.6.1, nixos/etesync-web: init module and test
Date: Tue, 20 Jul 2021 11:23:52 +0000
Message-ID: <130680.rc673034817@nixpkgs.nixlore.dev>
In-Reply-To: <130680.patch.b01164cf6d49@nixpkgs.nixlore.dev>
References: <130680@nixpkgs.nixlore.dev> <130680.patch.b01164cf6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130680#discussion_r673034817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/etesync-web/default.nix b/pkgs/servers/web-apps/etesync-web/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +mkYarnPackage rec {
> +  pname = "etesync-web";
> +  version = "v0.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "etesync";
> +    repo = "etesync-web";
> +    rev = "c0d884afd7499d3174b405bb10a2629eec376ecc";

```suggestion
  version = "0.6.1";

  src = fetchFromGitHub {
    owner = "etesync";
    repo = "etesync-web";
    rev = "v${version}";
```
