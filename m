From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.18.0 -> 6.18.1
Date: Sun, 13 Dec 2026 23:28:49 +0000
Message-ID: <601908.c7682592779@nixpkgs.nixlore.dev>
In-Reply-To: <601908@nixpkgs.nixlore.dev>
References: <601908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601908#issuecomment-7682592779
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))
> 
> Command: `nixpkgs-review pr 601908` Commit: [`d31212be753e391693da96e235a07237d004f34d`](https://github.com/NixOS/nixpkgs/commit/d31212be753e391693da96e235a07237d004f34d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d31212be753e391693da96e235a07237d004f34d..pull/601908/head)) Merge: [`fa22361b47e8a96bd4f2b29cdc9a3a7a5f9852e5`](https://github.com/NixOS/nixpkgs/commit/fa22361b47e8a96bd4f2b29cdc9a3a7a5f9852e5)
> 
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49161128871/attempts/1
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
>     * traccar

Can you please retry with `sandbox = false`? Hydra disables the sandbox for Darwin by default:
```
nix-repl> :lf github:NixOS/infra

nix-repl> darwinConfigurations.norwegian-blue.config.nix.settings.sandbox
false
```
