From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin path discovery for Qt 6
Date: Fri, 09 Jun 2023 03:06:17 +0000
Message-ID: <236770.c1583890739@nixpkgs.nixlore.dev>
In-Reply-To: <236770@nixpkgs.nixlore.dev>
References: <236770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236770#issuecomment-1583890739
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was actually intentionally omitted, I felt that loading random plugins from the PATH is just, an incorrect behavior. And if you do need that to happen, you may just set appropriate `environment.profileRelativeEnvVars`, which is already done in `nixos/modules/config/qt.nix`
