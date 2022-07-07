From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Thu, 07 Jul 2022 06:50:16 +0000
Message-ID: <103746.c1177161327@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1177161327
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of `autoLogin.delay` which seems to now simply disable auto login, you can do something like `services.xserver.displayManager.job.preStart = "sleep 5";` which is even more of a huge hack, but it seems to work.

Still happening with latest unstable. This sleep works around it for me, though.
