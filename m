From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk4:_4.8.2_=E2=86=92_4.8.3?=
Date: Sat, 24 Dec 2022 09:14:59 +0000
Message-ID: <207322.c1364495251@nixpkgs.nixlore.dev>
In-Reply-To: <207322@nixpkgs.nixlore.dev>
References: <207322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207322#issuecomment-1364495251
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, hydra says that some `libshumate` tests are failing, probably introduced here: https://hydra.nixos.org/build/202846003

I wonder if we should do something like `export GTK_A11Y=none` to its checkPhase.
