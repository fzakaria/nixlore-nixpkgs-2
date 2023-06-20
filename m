From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 20 Jun 2023 20:21:26 +0000
Message-ID: <238820.c1599444677@nixpkgs.nixlore.dev>
In-Reply-To: <238820@nixpkgs.nixlore.dev>
References: <238820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599444677
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appimages suck, appimages that bundle old Qt versions extra suck, you can unset QT_PLUGIN_PATH if you really want them to work, but please don't.
