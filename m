From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: 9.0.2 -> 10.0.0
Date: Sun, 23 Apr 2023 10:40:40 +0000
Message-ID: <225306.c1519029240@nixpkgs.nixlore.dev>
In-Reply-To: <225306@nixpkgs.nixlore.dev>
References: <225306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225306#issuecomment-1519029240
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still haven't tested the situation under qt 6.5, qtwebengine inevitably needs to be recompiled，qt6 packaging has changed a lot

I believe `qt6.qtwebengine` has been built and cached on `cache.nixos.org`, and `nixpkgs-review` should work without rebuilding Qt. Maybe you just need to rebase locally?
