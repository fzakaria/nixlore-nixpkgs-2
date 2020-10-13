From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.{matklad.rust-analyzer,vadimcn.vscode-lldb}: fix build error
Date: Tue, 13 Oct 2020 13:59:56 +0000
Message-ID: <100358.rc503976229@nixpkgs.nixlore.dev>
In-Reply-To: <100358.r507467471@nixpkgs.nixlore.dev>
References: <100358@nixpkgs.nixlore.dev> <100358.r507467471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100358#discussion_r503976229
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/update.sh b/pkgs/development/tools/rust/rust-analyzer/update.sh
> @@ -51,6 +51,10 @@ build_deps="../../../../misc/vscode-extensions/rust-analyzer/build-deps"
>  jq '{ name, version, dependencies: (.dependencies + .devDependencies) }' "$node_src/package.json" \
>      >"$build_deps/package.json.new"
>  
> +# FIXME: Workaround for https://github.com/NixOS/nixpkgs/issues/100077

Could you also add a comment explaining how this workaround solves the problem?
