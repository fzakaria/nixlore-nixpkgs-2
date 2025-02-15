From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtbase
Date: Sat, 15 Feb 2025 14:48:55 +0000
Message-ID: <228371.c2660954891@nixpkgs.nixlore.dev>
In-Reply-To: <228371@nixpkgs.nixlore.dev>
References: <228371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228371#issuecomment-2660954891
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anybody have a idea to 'fix' building of qtbase5 when setting 'nixpkgs.hostPlatform.gcc'.
By example restore building for this pkgs as it should be for 'vanilla x86'. Ive tried some overlay implementation but without success..
So for now I've 'banned' every qt5 deps of my config but that's not ideal
