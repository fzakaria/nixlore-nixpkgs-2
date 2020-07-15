From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: depends on broken gst-plugins-base
Date: Wed, 15 Jul 2020 14:50:29 +0000
Message-ID: <93174.c658814943@nixpkgs.nixlore.dev>
In-Reply-To: <93174@nixpkgs.nixlore.dev>
References: <93174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93174#issuecomment-658814943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't think this could possibly depend on the old version.
We'd just need to switch everything to `gst_all_1.*`.
