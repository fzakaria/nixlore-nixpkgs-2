From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 08 Nov 2022 12:05:32 +0000
Message-ID: <192285.c1307101746@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1307101746
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Akkoma may not unlink its listening socket by itself. Removing it during service shutdown helps:

@illdefined Sorry for the drive-by comment, but can't you rely on systemd removing the whole `RuntimeDirectory` after the service si stopped?
