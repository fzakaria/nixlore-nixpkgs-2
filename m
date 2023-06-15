From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel-tools: init at 0.4.0
Date: Thu, 15 Jun 2023 05:59:54 +0000
Message-ID: <234501.rc1230472687@nixpkgs.nixlore.dev>
In-Reply-To: <234501.rc1230329885@nixpkgs.nixlore.dev>
References: <234501@nixpkgs.nixlore.dev> <234501.rc1230329885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234501#discussion_r1230472687
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gg/default.nix b/pkgs/applications/version-management/gg/default.nix
> @@ -30,7 +30,6 @@ in buildGoModule {
>    ldflags = [
>      "-s" "-w"
>      "-X" "main.versionInfo=${version}"
> -    "-X" "main.buildCommit=${commit}"

I must have messed something up, fixed it.
