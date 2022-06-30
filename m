From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LDAP: NSLCD.conf File not generated if extraConfig more than one line long
Date: Thu, 30 Jun 2022 00:19:06 +0000
Message-ID: <179641.c1170615965@nixpkgs.nixlore.dev>
In-Reply-To: <179641@nixpkgs.nixlore.dev>
References: <179641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179641#issuecomment-1170615965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I've worked on the module.
Looks like your file is written by a systemd service. Did you check the log with, say, `journalctl -u nslcd.service -n 100`?
That's all I can do, I'll defer to the others now.
