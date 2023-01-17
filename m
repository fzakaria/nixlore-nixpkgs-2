From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtbase, qt6.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH too avoid omitting
Date: Tue, 17 Jan 2023 02:23:56 +0000
Message-ID: <210744.c1384757258@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744#issuecomment-1384757258
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I thought again what if instead of hard-coding it: I append a default value ?
I preserve original behavior `QT_QPA_PLATFORM_PLUGIN_PATH` affect the runtime and we forget we get the default platform style.
