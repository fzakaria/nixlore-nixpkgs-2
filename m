From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 12:23:49 +0000
Message-ID: <243726.r1531733941@nixpkgs.nixlore.dev>
In-Reply-To: <243726@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#pullrequestreview-1531733941
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See comment on the default.nix in postInstall
Malformed install command

Also, from  [discord](https://discord.com/channels/568306982717751326/570351733780381697/1130112971138404402)

NobbZ
>To get services working, you need to write a module that covers that.
If unit files are provided by the build, it is good to put them to ~$out/share/systemd IIRC~

mr_headroom
> the correct place for systemd unit files seems to be $out/lib/systemd/system/
