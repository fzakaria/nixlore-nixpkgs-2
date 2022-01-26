From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePass cannot save config
Date: Wed, 26 Jan 2022 15:31:09 +0000
Message-ID: <138737.c1022312976@nixpkgs.nixlore.dev>
In-Reply-To: <138737@nixpkgs.nixlore.dev>
References: <138737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138737#issuecomment-1022312976
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From that issue:

> On Linux systems, the local configuration file is typically stored in '$XDG_CONFIG_HOME/KeePass' 

Why is the Nix package trying to save it in `/lib` in its store path?
