From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtbase, qt6.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH too avoid omitting
Date: Sat, 14 Jan 2023 20:27:41 +0000
Message-ID: <210744.c1382909330@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744#issuecomment-1382909330
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapQtAppsHook basically just adds all the right environment variables and then runs the application. If it fails during tests, you will probably need to set the environment variables yourself.
