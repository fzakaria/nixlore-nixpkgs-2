From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Sat, 07 Oct 2023 00:09:32 +0000
Message-ID: <256170.rc1349401868@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#discussion_r1349401868
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
> @@ -6,6 +6,7 @@
>    "@microsoft/rush" = "rush";
>    "@webassemblyjs/cli-1.11.1" = "wasm2wast";
>    "@withgraphite/graphite-cli" = "gt";
> +  "@protobuf-ts/plugin" = "protoc-gen-ts";

I believe this list should be in alphabetical order
```suggestion
  "@microsoft/rush" = "rush";
  "@protobuf-ts/plugin" = "protoc-gen-ts";
  "@webassemblyjs/cli-1.11.1" = "wasm2wast";
  "@withgraphite/graphite-cli" = "gt";
```
