From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.0.1 -> 4.1.1
Date: Mon, 10 Jul 2023 22:45:36 +0000
Message-ID: <242569.rc1258981709@nixpkgs.nixlore.dev>
In-Reply-To: <242569.rc1258978330@nixpkgs.nixlore.dev>
References: <242569@nixpkgs.nixlore.dev> <242569.rc1258978330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242569#discussion_r1258981709
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pokefinder/set-desktop-file-name.patch b/pkgs/tools/games/pokefinder/set-desktop-file-name.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 3e58a381..2e7e4a86 100644
> +--- a/Source/main.cpp
> ++++ b/Source/main.cpp
> +@@ -69,6 +69,7 @@ int main(int argc, char *argv[])
> + {
> +     QApplication a(argc, argv);
> +     a.setApplicationName("PokeFinder");
> ++    a.setDesktopFileName("pokefinder");

From what I can tell, the default is an empty string. I think this *might* be an issue with Qt 6?
