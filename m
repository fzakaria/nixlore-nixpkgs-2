From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: 16.6.2 -> 16.7.5
Date: Sun, 23 Jul 2023 21:43:02 +0000
Message-ID: <244768.rc1271561646@nixpkgs.nixlore.dev>
In-Reply-To: <244768.patch.8a1a9ffe48ee@nixpkgs.nixlore.dev>
References: <244768@nixpkgs.nixlore.dev> <244768.patch.8a1a9ffe48ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244768#discussion_r1271561646
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -15,12 +15,12 @@ let
>    }.${system} or throwSystem;
>  
>    sha256 = {
> -    x86_64-linux = "sha256-yNyQ3cmy0Rc2+8EygMJwB/kmmmOiyq5V+7dyFFHyaVA=";
> +    x86_64-linux = "sha256-/Die6tpidmt3dTzW7mEnQJG5vlxue4sT44PcAa7lrgk=";
>      x86_64-darwin = "sha256-sODceZObYQned+opKQ4BgRZxlJQ12c2D01+FG8JF2N0=";
>      aarch64-darwin = "sha256-sODceZObYQned+opKQ4BgRZxlJQ12c2D01+FG8JF2N0=";

I think you also need to update these hashes
