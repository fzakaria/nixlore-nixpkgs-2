From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: sbsign warns about gaps in the section table and Secure Boot fails
Date: Mon, 06 Jun 2022 17:54:41 +0000
Message-ID: <176584.c1147722852@nixpkgs.nixlore.dev>
In-Reply-To: <176584@nixpkgs.nixlore.dev>
References: <176584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176584#issuecomment-1147722852
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit might be the culprit: f5c243d6c291671d256ec12a4c6805e9cb049565
I will try confirm this, but since it requires rebuilding systemd, it'll take a while.
