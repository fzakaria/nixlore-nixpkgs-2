From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start Waydroid session (loop mountpoint busy)
Date: Sun, 05 Jun 2022 16:35:17 +0000
Message-ID: <169593.c1146844593@nixpkgs.nixlore.dev>
In-Reply-To: <169593@nixpkgs.nixlore.dev>
References: <169593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169593#issuecomment-1146844593
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, it should not be necessary to manually start the waydroid container after restarting the systemd service. Instead, after restarting the service run: `waydroid show-full-ui`.
