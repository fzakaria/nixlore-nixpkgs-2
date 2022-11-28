From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.6.2 segfault
Date: Mon, 28 Nov 2022 21:24:45 +0000
Message-ID: <203322.c1329780894@nixpkgs.nixlore.dev>
In-Reply-To: <203322@nixpkgs.nixlore.dev>
References: <203322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203322#issuecomment-1329780894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you're right. `rm -rf ~/.cache/Nextcloud` did it for me. Hopefully this'll be fixed once and for all for all qt apps
