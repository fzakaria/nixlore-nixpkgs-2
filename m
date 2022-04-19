From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 20:11:29 +0000
Message-ID: <169296.c1103081357@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1103081357
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't checked if this affects current Qt5 ~~qtbase~~ Qt packages in general as well, but during some moc-related steps of the build it seems to ignore the `--cores` value? I tried building with `--cores 12`, it did not care about the limit :sweat_smile:.

![Bildschirmfoto von 2022-04-19 22-01-49](https://user-images.githubusercontent.com/23431373/164086236-a78ebb1b-2182-4d2c-9ca6-880950e3ca8e.png)
