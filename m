From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2022-07-11 -> 2022-08-01
Date: Tue, 02 Aug 2022 03:08:59 +0000
Message-ID: <184693.rc935073968@nixpkgs.nixlore.dev>
In-Reply-To: <184693.patch.a90393eef84c@nixpkgs.nixlore.dev>
References: <184693@nixpkgs.nixlore.dev> <184693.patch.a90393eef84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184693#discussion_r935073968
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/ignore-git-and-rustfmt-tests.patch b/pkgs/development/tools/rust/rust-analyzer/ignore-git-and-rustfmt-tests.patch
> @@ -7,12 +7,4 @@
> [...]
>   fn check_code_formatting() {
>       let _dir = pushd(sourcegen::project_root()).unwrap();
> -     let _e = pushenv("RUSTUP_TOOLCHAIN", "stable");
> -@@ -138,6 +139,7 @@ fn check_cargo_toml(path: &Path, text: String) -> () {
> - }
> - 
> - #[test]
> -+#[ignore]

Since git tests are removed upstream, we could rename this patch file to `ignore-rustfmt-tests.patch`.
