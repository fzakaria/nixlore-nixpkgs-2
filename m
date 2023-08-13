From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: switch to using qt5
Date: Sun, 13 Aug 2023 06:20:19 +0000
Message-ID: <248367.c1676247523@nixpkgs.nixlore.dev>
In-Reply-To: <248367@nixpkgs.nixlore.dev>
References: <248367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248367#issuecomment-1676247523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These warnings are mostly safe to ignore, as both qt5 and qt6 use the same search path for plugins (`QT_PLUGIN_PATH`), there's little we can do to suppress them.
