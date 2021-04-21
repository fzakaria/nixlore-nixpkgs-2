From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Wed, 21 Apr 2021 03:00:50 +0000
Message-ID: <120018.rc617167589@nixpkgs.nixlore.dev>
In-Reply-To: <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.patch.b7387c5cf461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r617167589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -21,8 +21,8 @@ stdenv.mkDerivation {
>      runHook preInstall
>      install -Dt $out/bin yadm
>      install -Dt $out/share/man/man1 yadm.1

That could use installManPage.
