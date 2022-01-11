From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't switch to flake config on NixOS 21.11
Date: Tue, 11 Jan 2022 01:44:37 +0000
Message-ID: <154317.c1009524355@nixpkgs.nixlore.dev>
In-Reply-To: <154317@nixpkgs.nixlore.dev>
References: <154317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154317#issuecomment-1009524355
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's necessary to rebuild the system once after adding the `experimental-features` options and *before* using the `--flake` option (between step 4 and 5 in your list).
