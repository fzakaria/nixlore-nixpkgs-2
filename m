From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: optionally run bazel tests in checkPhase
Date: Fri, 23 Sep 2022 16:29:47 +0000
Message-ID: <192639.rc978857703@nixpkgs.nixlore.dev>
In-Reply-To: <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
References: <192639@nixpkgs.nixlore.dev> <192639.patch.6b1a33bede0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192639#discussion_r978857703
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -45,14 +49,56 @@ buildBazelPackage rec {
> [...]
> +      verilog/tools/formatter/format_stdin_inplace_test.sh \
> +      verilog/tools/lint/lint_tool_test.sh \
> +      verilog/tools/kythe/verilog_kythe_extractor_test.sh \
> +      verilog/tools/kythe/verification_test.sh \
> +      verilog/tools/obfuscator/obfuscate_test.sh \
> +      verilog/tools/ls/verible-verilog-ls_test.sh \
> +      bazel/build-version.py \
> +      releasing/docker-run.sh \

The files in `releasing/` are probably not needed to patchshebang
