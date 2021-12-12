From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.appcenter: re-add patch for disable packagekit backend
Date: Sun, 12 Dec 2021 05:18:53 +0000
Message-ID: <150372.rc767224837@nixpkgs.nixlore.dev>
In-Reply-To: <150372.patch.c65f6852e4f5@nixpkgs.nixlore.dev>
References: <150372@nixpkgs.nixlore.dev> <150372.patch.c65f6852e4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150372#discussion_r767224837
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.xml b/nixos/modules/services/x11/desktop-managers/pantheon.xml
> @@ -105,8 +105,14 @@ switchboard-with-plugs.override {
>      </term>
>      <listitem>
>       <para>
> -      AppCenter has been available since 20.03, but it is of little use. This is because there is no functioning PackageKit backend for Nix 2.0. The Flatpak backend will not work before <link xlink:href="https://github.com/elementary/appcenter/issues/1076">flag for Flatpak-only</link> is provided. See this <link xlink:href="https://github.com/NixOS/nixpkgs/issues/70214">issue</link>.
> +      AppCenter has been available since 20.03, but it is of little use. This is because there is no functioning PackageKit backend for Nix 2.0. Starting from 21.11, the Flatpak backend should work so you can install some Flatpak applications using it. See this <link xlink:href="https://github.com/NixOS/nixpkgs/issues/70214">issue</link>.

Still "Starting from 21.11" because appcenter is also not working on 21.11 and I plan to backport this.
