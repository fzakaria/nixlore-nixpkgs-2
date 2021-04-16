From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Fri, 16 Apr 2021 17:24:30 +0000
Message-ID: <119236.c821324571@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-821324571
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system `hostname` is already from the GNU inetutils [0] but I've installed it manually so that could explain it. I haven't looked into other implementations and I'm not sure if it would be viable to switch.

[0]: I just realized that we still haven't updated to the new 2.0 release. The previous one (1.9.4) is from the end of 2011. (cc @matthewbauer)
