From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Thu, 26 Aug 2021 20:37:53 +0000
Message-ID: <120759.rc696960932@nixpkgs.nixlore.dev>
In-Reply-To: <120759.patch.3ddd26fdf60d@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev> <120759.patch.3ddd26fdf60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#discussion_r696960932
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -706,6 +706,11 @@ environment.systemPackages = [
>       for details.
>      </para>
>     </listitem>
> +   <listitem>

this should target `nixos/doc/manual/release-notes/rl-2111.section.md` and generate with `nixos/doc/manual/md-to-db.sh`
