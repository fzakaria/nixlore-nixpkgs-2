From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Tue, 31 Oct 2023 04:09:01 +0000
Message-ID: <239814.c1786409701@nixpkgs.nixlore.dev>
In-Reply-To: <239814@nixpkgs.nixlore.dev>
References: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814#issuecomment-1786409701
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, QT_SCREEN_SCALE_FACTORS that is set by KDE forces Qt to always act like this option is turned on.
