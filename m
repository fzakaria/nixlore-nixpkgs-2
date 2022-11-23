From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 23 Nov 2022 02:46:31 +0000
Message-ID: <201951.c1324479113@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1324479113
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still another option is to write [a fontconfig to exclude all but the latin fonts](https://unix.stackexchange.com/questions/534284/reject-all-fonts-from-a-directory-except-one-with-fontconfig) and then load this with FONTCONFIG_FILE for each application that don't have good font menus. But last I tried all the applications I use can handle the 200-ish fonts in Noto just fine. Which programs in particular are problematic?
