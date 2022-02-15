From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uniffi-bindgen: init at 0.17.0
Date: Tue, 15 Feb 2022 14:46:51 +0000
Message-ID: <159617.rc806910022@nixpkgs.nixlore.dev>
In-Reply-To: <159617.patch.222ce00ca914@nixpkgs.nixlore.dev>
References: <159617@nixpkgs.nixlore.dev> <159617.patch.222ce00ca914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159617#discussion_r806910022
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/uniffi-bindgen/default.nix b/pkgs/development/tools/uniffi-bindgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "uniffi-bindgen";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mozilla";
> +    repo = "uniffi-rs";
> +    rev = "01a9266cef151e57b2d1f98f0dbfd524fc2c72ea"; # no tag for this release yet
> +    sha256 = "sha256-7/3J77xMdx8xhrlUSpBQyU5uOKH6q/AnYA8kqEMJxRQ=";

Upstream just pushed the tag: https://github.com/mozilla/uniffi-rs/pull/1163#issuecomment-1040353354

```suggestion
    rev = "v${version}";
    hash = "sha256-EGyJrW0U/dnKT7OWgd8LehCyvj6mxud3QWbBVyhoK4Y=";
```
