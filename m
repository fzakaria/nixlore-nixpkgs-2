From: "zmitchell" <zmitchell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 23:59:30 +0000
Message-ID: <250885.rc1306235549@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.271eb0299503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306235549
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -0,0 +1,124 @@
> [...]
> +/// See the `eval.nix` file for how this is achieved on the Nix side
> +pub fn check_values<W: io::Write>(
> +    writer: &mut ErrorWriter<W>,
> +    nixpkgs: &structure::Nixpkgs,
> +    extra_nix_path: Option<&OsStr>,
> +) -> anyhow::Result<()> {
> +    // Write the list of packages we need to check into a temporary JSON file.
> +    // This can the get read by the Nix evaluation.

```suggestion
    // This can then get read by the Nix evaluation.
```
