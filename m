From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: create symlink manually
Date: Tue, 29 Dec 2020 10:55:20 +0000
Message-ID: <107781.c752034323@nixpkgs.nixlore.dev>
In-Reply-To: <107781@nixpkgs.nixlore.dev>
References: <107781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107781#issuecomment-752034323
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes kinfocenter for me:
* patch CMakeLists.txt for kinfocenter: https://github.com/hamburger1984/nixpkgs/commit/11a77e870ef6a67c4382f674e92b84a373355031
* don't specify outputs for systemsettings (this moves the executable into the bin folder of systemsettings output): https://github.com/hamburger1984/nixpkgs/commit/fb65f8cf888aeb406f3195645c487784134166e7
