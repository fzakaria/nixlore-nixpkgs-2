From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-12-16 -> nightly-2023-04-10
Date: Wed, 26 Apr 2023 18:06:35 +0000
Message-ID: <225831.rc1178229359@nixpkgs.nixlore.dev>
In-Reply-To: <225831.patch.59dc473937c2@nixpkgs.nixlore.dev>
References: <225831@nixpkgs.nixlore.dev> <225831.patch.59dc473937c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225831#discussion_r1178229359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/unify-dasp-version.patch b/pkgs/applications/emulators/ruffle/unify-dasp-version.patch
> @@ -0,0 +1,113 @@
> [...]
> ++++ b/Cargo.toml
> +@@ -71,3 +71,6 @@ inherits = "release"
> + 
> + [profile.web-wasm-extensions]
> + inherits = "release"
> ++
> ++[patch.crates-io]
> ++dasp_sample = { git = "https://github.com/RustAudio/dasp", rev = "f05a703" }

```suggestion
+dasp_sample = { git = "https://github.com/RustAudio/dasp", rev = "f05a703d247bb504d7e812b51e95f3765d9c5e94" }
```
