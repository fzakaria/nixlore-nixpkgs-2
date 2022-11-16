From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 14:47:37 +0000
Message-ID: <201441.rc1024100784@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024100784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch b/pkgs/os-specific/linux/firmware/fwupd/0003-nixos-introduce-installed_test_prefix.patch
> @@ -33,27 +44,17 @@ index b91dd037..d7e20b18 100644
> [...]
> ---- a/plugins/redfish/fu-self-test.c
> -+++ b/plugins/redfish/fu-self-test.c
> -@@ -27,7 +27,7 @@ fu_test_is_installed_test(void)
> - 	const gchar *builddir = g_getenv("G_TEST_BUILDDIR");
> - 	if (builddir == NULL)
> - 		return FALSE;
> --	return g_str_has_prefix(builddir, FWUPD_PREFIX);
> -+	return g_str_has_prefix(builddir, FWUPD_INSTALLED_TEST_PREFIX);

:heavy_check_mark:  Removed in https://github.com/fwupd/fwupd/commit/99002a7a1816f255ddb4560bdae8f7b6c7f16f7f#diff-77dd31f1b37272a66dc591c3260e1076c5d797dfed8fbaa44a0c70f596534490
