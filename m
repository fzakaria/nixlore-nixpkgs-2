From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Tue, 31 May 2022 20:09:02 +0000
Message-ID: <175243.rc886088024@nixpkgs.nixlore.dev>
In-Reply-To: <175243@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#discussion_r886088024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/libfontconfig.patch b/pkgs/applications/terminal-emulators/kitty/libfontconfig.patch
> @@ -0,0 +1,22 @@
> [...]
> +index 9710f210..803ce242 100644
> +--- a/kitty/fontconfig.c
> ++++ b/kitty/fontconfig.c
> +@@ -80,13 +80,7 @@ static struct {
> + static void
> + load_fontconfig_lib(void) {
> +         const char* libnames[] = {
> +-#if defined(_KITTY_FONTCONFIG_LIBRARY)

Can't we define this compile option?
