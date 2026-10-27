From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 12:39:53 +0000
Message-ID: <575637.rc4388758119@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4388758119
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027123953.T9wnRDtHDiZD41FAcEM9H3w-VtmIgjXmxgmr1AoXbIk@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "lzj15";
> +    repo = "rill";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
