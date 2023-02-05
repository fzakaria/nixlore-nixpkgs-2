From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 250.9 causes loopback to lose addresses when resuming from suspend
Date: Sun, 05 Feb 2023 20:53:02 +0000
Message-ID: <214767.c1418261720@nixpkgs.nixlore.dev>
In-Reply-To: <214767@nixpkgs.nixlore.dev>
References: <214767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214767#issuecomment-1418261720
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, you are correct. I missed it as it is in a separate file that is the same for both machines. No other `networking` configuration is present, though.
