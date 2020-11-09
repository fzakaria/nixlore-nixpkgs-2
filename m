From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Mon, 09 Nov 2020 13:41:29 +0000
Message-ID: <102946.c724020488@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-724020488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this in `gnome-control-center` in `staging-next` too. Weirdly, when I click on some location on map, it briefly shows the correct timezone before changing to UTC. And if I click the map second time without moving cursor, it reverts to the correct timezone.
