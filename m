From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 20 Jun 2023 20:32:47 +0000
Message-ID: <238820.c1599456711@nixpkgs.nixlore.dev>
In-Reply-To: <238820@nixpkgs.nixlore.dev>
References: <238820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599456711
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, non-Plasma DEs generally don't set QT_PLUGIN_PATH, but Plasma relies on it for discovering its own plugins, and so does most other KDE software.
