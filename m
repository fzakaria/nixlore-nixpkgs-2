From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi cannot be built with enableControllers
Date: Sun, 14 Jun 2020 21:28:01 +0000
Message-ID: <90235.c643824526@nixpkgs.nixlore.dev>
In-Reply-To: <90235@nixpkgs.nixlore.dev>
References: <90235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90235#issuecomment-643824526
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the `default` and `snes` game controllers are installed by default, so they cause a conflict when enabled again. Since I am not interested in other controllers than the default, I am simply disabling `enableControllers`.

I think a quick fix would be to remove `default` and `snes` from the controller installed by `enableControllers`.
