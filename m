From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sslh depends on nscd
Date: Tue, 04 Jan 2022 13:37:16 +0000
Message-ID: <105353.c1004818380@nixpkgs.nixlore.dev>
In-Reply-To: <105353@nixpkgs.nixlore.dev>
References: <105353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105353#issuecomment-1004818380
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if the problem happens less often when you do `systemd.services.nscd.stopIfChanged = false`?
