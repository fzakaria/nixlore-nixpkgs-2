From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlclock: init at 1.0.1
Date: Thu, 24 Mar 2022 00:18:00 +0000
Message-ID: <164973.rc833818982@nixpkgs.nixlore.dev>
In-Reply-To: <164973.patch.664aae266284@nixpkgs.nixlore.dev>
References: <164973@nixpkgs.nixlore.dev> <164973.patch.664aae266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164973#discussion_r833818982
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wlclock/default.nix b/pkgs/applications/misc/wlclock/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wlclock";
> +  version = "v1.0.1";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~leon_plickat";
> +    repo = "wlclock";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
