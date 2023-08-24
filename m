From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark: init at unstable-2023-08-22
Date: Thu, 24 Aug 2023 22:25:46 +0000
Message-ID: <251208.rc1304932664@nixpkgs.nixlore.dev>
In-Reply-To: <251208.rc1304901022@nixpkgs.nixlore.dev>
References: <251208@nixpkgs.nixlore.dev> <251208.rc1304901022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251208#discussion_r1304932664
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bark/default.nix b/pkgs/tools/audio/bark/default.nix
> @@ -0,0 +1,29 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +, pkg-config
> +, alsa-lib
> +, speexdsp
> +}:
> +rustPlatform.buildRustPackage {

https://ryantm.github.io/nixpkgs/ hasn't been updated for 9 months[^1].

Please refer to the officially hosted version at <https://nixos.org/manual/nixpkgs/stable/> and <https://nixos.org/manual/nixpkgs/unstable/>.

You can hotlink to a specific section there as well.
For example, the section you are referring to:
https://nixos.org/manual/nixpkgs/stable/#sec-syntax

But you usually want to follow the latest ("unstable") version of the manual for nixpkgs, <https://nixos.org/manual/nixpkgs/unstable/>.

However, there has been some re-structuring and moving section between documents lately.
See #245243.

Meaning, this section has since been moved to the `CONTRIBUTING.md`.
And then, as a follow-up in #247424, the quote you are referring to, has been dropped entirely due to various reasons :)

---

Yeah, I know, it's all a big mess 🫠

[^1]: Last "deploy" is from 2022-11-10 (https://github.com/ryantm/nixpkgs/tree/gh-pages)
