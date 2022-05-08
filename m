From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix builds for x86_64-linux and aarch64-linux
Date: Sun, 08 May 2022 23:00:12 +0000
Message-ID: <172099.rc867552419@nixpkgs.nixlore.dev>
In-Reply-To: <172099.patch.defb2298de66@nixpkgs.nixlore.dev>
References: <172099@nixpkgs.nixlore.dev> <172099.patch.defb2298de66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172099#discussion_r867552419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/bump-brotli.patch b/pkgs/servers/http/envoy/bump-brotli.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -510,8 +510,8 @@ REPOSITORY_LOCATIONS_SPEC = dict(
> +         project_url = "https://brotli.org",
> +         # Use the dev branch of brotli to resolve compilation issues.
> +         # TODO(rojkov): Remove when brotli > 1.0.9 is released.
> +-        version = "0cd2e3926e95e7e2930f57ae3f4885508d462a25",
> +-        sha256 = "93810780e60304b51f2c9645fe313a6e4640711063ed0b860cfa60999dd256c5",
> ++        version = "27dd7265403d8e8fed99a854b9c3e1db7d79525f",
> ++	sha256 = "e71238b12e30233bdf25997132b29ae49639a69f33fdef3ae18a47abfc0d5e4c",

```suggestion
+        sha256 = "e71238b12e30233bdf25997132b29ae49639a69f33fdef3ae18a47abfc0d5e4c",
```
spaces ftw
