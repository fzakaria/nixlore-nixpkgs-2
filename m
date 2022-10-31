From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sslh depends on nscd
Date: Mon, 31 Oct 2022 15:27:17 +0000
Message-ID: <105353.c1297261344@nixpkgs.nixlore.dev>
In-Reply-To: <105353@nixpkgs.nixlore.dev>
References: <105353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105353#issuecomment-1297261344
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I took the time to make some rough statistics: it happened about twice a month in 2021 and once a month in 2022 (it's not 100% reliable because I don't keep logs so long). I'm adding `systemd.services.nscd.stopIfChanged = false` and I can get back to you next year :)

the issue does not happen anymore. Honestly I lost track of all the attempted fixes, and anyway nscd is not used for non overlaid packages anymore, so feel free to close or not.
