From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Thu, 01 Dec 2022 22:45:31 +0000
Message-ID: <201951.c1334541563@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1334541563
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source repositories for the non-language-specific "Noto Sans" fonts is called [notofonts/latin-greek-cyrillic](https://github.com/notofonts/latin-greek-cyrillic), so I would potentially suggest `noto-fonts-latin-greek-cyrillic`. Though in that case including Math, Music and Symbols is arguably confusing, but maybe omitting them would be for the best in a variant designed to minimize disk space and font picker entries. (I suppose we could have packages for every single font if we really wanted...)


I don't see the point of an -uncommon package if the smaller package will only be installed by opt-in user choice; you should never end up with a situation where the complete package and the smaller one are both installed unless you explicitly set it up that way.
