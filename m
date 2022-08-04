From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: pin webassemblyjs to 1.11.1
Date: Thu, 04 Aug 2022 11:01:05 +0000
Message-ID: <185101.rc937648944@nixpkgs.nixlore.dev>
In-Reply-To: <185101.rc937597094@nixpkgs.nixlore.dev>
References: <185101@nixpkgs.nixlore.dev> <185101.rc937597094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185101#discussion_r937648944
X-GitHub-Login: winterqt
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

Maybe the commit description is the best place? At least then `git blame` on this file will show why it was added.
