From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Zig: reword
Date: Tue, 22 Aug 2023 10:15:48 +0000
Message-ID: <250532.rc1301422653@nixpkgs.nixlore.dev>
In-Reply-To: <250532.rc1300826838@nixpkgs.nixlore.dev>
References: <250532@nixpkgs.nixlore.dev> <250532.rc1300826838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250532#discussion_r1301422653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://ziglang.org/";
>      changelog = "https://ziglang.org/download/${finalAttrs.version}/release-notes.html";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ andrewrk ] ++ lib.teams.zig.members;
> +    maintainers = [ lib.maintainers.andrewrk ] ++ lib.teams.zig.members;

Because `with` has unintuitive behavior, especially outside "simple" expressions.
