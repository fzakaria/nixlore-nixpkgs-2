From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 13 Sep 2025 13:49:49 +0000
Message-ID: <260006.c3288388046@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-3288388046
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can we get an update on this? I am also now running this module on a vps (will be in production soon), and it seems great compared to the old one, i would love to have this merged upstream.

PS:
`prosodyctl_service_warnings = mkDefault false;`
This should probably be included in the default settings, since the module uses prosodyctl start. A warning is printed on startup if this is not set.
