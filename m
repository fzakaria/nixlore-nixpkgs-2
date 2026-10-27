From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 08:00:08 +0000
Message-ID: <575637.rc4386257747@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4386257747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027080008.FHwaHROWSjUiRlk9lTFHHhXTtSiyh_3i4vJULSWscGw@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "lzj15";
> +    repo = "rill";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-RwHjFImII99ZMNnD0hAK+DmJPnQgZIFcOShhj8wNa+E=";

```suggestion
    hash = "sha256-KRwvk1yeq1urgNpPH2ZK25orlFE0/KzCKhUsCVVjrhE=";
```
