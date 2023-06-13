From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.207.0 -> 0.208.0
Date: Tue, 13 Jun 2023 10:39:48 +0000
Message-ID: <237465.rc1227917502@nixpkgs.nixlore.dev>
In-Reply-To: <237465.patch.fb7456dbd628@nixpkgs.nixlore.dev>
References: <237465@nixpkgs.nixlore.dev> <237465.patch.fb7456dbd628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237465#discussion_r1227917502
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {

Here, I recommend using the `finalAttrs` pattern. To learn more about it, I suggest referring to the following resources:

1. Historical Discussion: The discourse thread at https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293 provides insights into the benefits of avoiding recursive expressions in Nixpkgs.
2. Documentation: The Nixpkgs manual provides detailed information on `mkDerivation` and recursive attributes. You can find it at https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes.
3. Implementation Example: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe.

I hope these resources provide valuable insights and guidance for your needs. If you have any further questions, feel free to ask.
