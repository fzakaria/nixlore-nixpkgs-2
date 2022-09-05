From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Mon, 05 Sep 2022 05:35:50 +0000
Message-ID: <139728.c1236556673@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1236556673
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley @jonahaberle are you achieving continuous (real-time) sync with those tools?

Neither of the two tools supports that by itself
- `google-drive-ocamlfuse` https://github.com/astrada/google-drive-ocamlfuse/issues/630, https://github.com/astrada/google-drive-ocamlfuse/issues/90
- `rclone` https://github.com/rclone/rclone/issues/249#issuecomment-371195391 .

If you're achieving it by using the tool as part of a more elaborate solution, would you mind sharing how you're doing that?
