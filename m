From: "smkuehnhold" <smkuehnhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Librum
Date: Sun, 21 Jan 2024 08:29:51 +0000
Message-ID: <256018.c1902553699@nixpkgs.nixlore.dev>
In-Reply-To: <256018@nixpkgs.nixlore.dev>
References: <256018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256018#issuecomment-1902553699
X-GitHub-Login: smkuehnhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a basic flake working in my fork of the librum client [here](https://github.com/smkuehnhold/Librum). Hopefully this can help get the ball rolling. Not sure how much time I can commit to this, so anyone feel free to take over if you are more motivated. To my untrained eye, it doesn't seem too complicated IMO. Its just a few patches here and there mainly to remove the in-tree deps. 

**Disclaimer**: This is basically a script kiddies-approach. I'm not very proficient with nix and even less so with cmake. There could be _several_ issues.

![librum-nix](https://github.com/NixOS/nixpkgs/assets/15946089/170d7b13-2dde-4fa1-886a-95654436511c)
As a side-note, I'd like to request the packaging of the [Librum-Server](https://github.com/Librum-Reader/Librum-Server) along with the client. I'm not sure if that should be rolled into its own issue, but I'm more-or-less just saying it here to announce that it is something I might look into myself. 

~~BTW it seems that self-hosting the Librum-Server [currently requires a patch/rebuild of the client](https://github.com/Librum-Reader/Librum-Server/blob/main/self-hosting/self-host-installation.md#configuration-for-the-client-application). I'm not sure how that coupling complicates things on the nixos module side of things, so just throwing that out there.~~ (It's just a config file... nevermind)
