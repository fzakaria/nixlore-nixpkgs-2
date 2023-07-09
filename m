From: "TarCV" <TarCV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-2023.3 openvpn plugin loading error
Date: Sun, 09 Jul 2023 01:53:53 +0000
Message-ID: <232794.c1627569887@nixpkgs.nixlore.dev>
In-Reply-To: <232794@nixpkgs.nixlore.dev>
References: <232794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232794#issuecomment-1627569887
X-GitHub-Login: TarCV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this issue is caused by Mullvad 2023.3 using OpenVPN 2.6.0 with a patch adding auth failure listener (also few others, probably not related to the issue). I've given a try at fixing this.
