From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 09 Aug 2021 12:18:37 +0000
Message-ID: <130380.rc685142804@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r685142804
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-translations.patch b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-translations.patch
> @@ -0,0 +1,56 @@
> [...]
> +--- a/src/meson.build
> ++++ b/src/meson.build
> +@@ -14,7 +14,8 @@ switchboard_dep = dependency('switchboard-2.0')
> + switchboard_plugsdir = switchboard_dep.get_pkgconfig_variable('plugsdir', define_variable: ['libdir', libdir])
> +
> + config_data = configuration_data()
> +-config_data.set('GETTEXT_PACKAGE', meson.project_name())
> ++config_data.set('GETTEXT_PACKAGE', meson.project_name() + '-plug')

~~I wasted 20 minutes on this diff~~, maybe report to upstream later. 🙃
