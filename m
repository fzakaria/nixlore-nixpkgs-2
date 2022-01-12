From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: use upstream units
Date: Wed, 12 Jan 2022 00:00:29 +0000
Message-ID: <154538.c1010486047@nixpkgs.nixlore.dev>
In-Reply-To: <154538@nixpkgs.nixlore.dev>
References: <154538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154538#issuecomment-1010486047
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I get what you mean now: no, the unit definitions are not merged into a new file.
If you run `systemctl cat mpd` you will understand: both files are parsed by systemd separately.
I think you can only see the result of the "merging" with `systemctl show mpd`.
