From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: pin webassemblyjs to 1.11.1
Date: Thu, 04 Aug 2022 10:04:11 +0000
Message-ID: <185101.rc937597094@nixpkgs.nixlore.dev>
In-Reply-To: <185101.patch.d763334cb374@nixpkgs.nixlore.dev>
References: <185101@nixpkgs.nixlore.dev> <185101.patch.d763334cb374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185101#discussion_r937597094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -21,11 +21,11 @@
> [...]
> -, "@webassemblyjs/repl"
> +, {"@webassemblyjs/cli": "1.11.1"}
> +, {"@webassemblyjs/repl": "1.11.1"}
>  , "@webassemblyjs/wasm-strip"
> -, "@webassemblyjs/wasm-text-gen"
> -, "@webassemblyjs/wast-refmt"
> +, {"@webassemblyjs/wasm-text-gen": "1.11.1"}
> +, {"@webassemblyjs/wast-refmt": "1.11.1"}

I just wanted to add suggest to add a comment here but json...
