From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Sat, 14 Oct 2023 17:29:13 +0000
Message-ID: <249670.c1763058351@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1763058351
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@id3v1669 see https://github.com/ArmCord/ArmCord/issues/407#issuecomment-1710643529

You can see the dev tools by running `QTWEBENGINE_REMOTE_DEBUGGING=someport discord-screenaudio` and then connecting to `localhost:someport` in a browser. Check for the `token` and `tokens` local storage items. If they're missing, then I would guess Discord is recognizing it as a non-browser client on Qt6 but not Qt5. On Flatpak, the tokens are not hidden.
