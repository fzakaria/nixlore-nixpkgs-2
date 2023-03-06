From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt6.wrapQtAppsHook` doesn't add `qtwayland` to `QT_PLUGIN_PATH`
Date: Mon, 06 Mar 2023 06:14:04 +0000
Message-ID: <219724.c1455518086@nixpkgs.nixlore.dev>
In-Reply-To: <219724@nixpkgs.nixlore.dev>
References: <219724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219724#issuecomment-1455518086
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the correct way to give QT6 applications `qtwayland` support is to add it as a build input; seems fair. Is there any reason why QT5 doesn't do the same thing?
