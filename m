From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Tue, 20 Jul 2021 08:25:43 +0000
Message-ID: <126285.c883202882@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-883202882
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintainer should allow tdesktop to use bundled libtgvoip that links to tg_owt.

@ilya-fedin could you elaborate what you mean by this? Does that mean we in Nixpkgs should use the bundled `Telegram/ThirdParty/libtgvoip` from Telegram-Desktop instead of the `libtgvoip` packaged in Nixpkgs (which is based on the same commit/version)?
