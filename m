From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {jesec,rakshasa}-rtorrent: allow passthrough of dependency.
Date: Thu, 23 Jun 2022 21:49:43 +0000
Message-ID: <178805.c1164913031@nixpkgs.nixlore.dev>
In-Reply-To: <178805@nixpkgs.nixlore.dev>
References: <178805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178805#issuecomment-1164913031
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only concern with this approach is that I'm not sure if it's adequate for your use (developing the client), solely because there are changes in libtorrent made in lockstep with the client, so using the release version of libtorrent with the trunk of rTorrent may not work out.

What do you think?
