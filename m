From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: fix deadlock with post-resume.{target,service}
Date: Sat, 12 Nov 2022 09:17:35 +0000
Message-ID: <199352.c1312421665@nixpkgs.nixlore.dev>
In-Reply-To: <199352@nixpkgs.nixlore.dev>
References: <199352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199352#issuecomment-1312421665
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have a point, although units are nice in some respects (logging, ordering etc.) However it's too late to do such a breaking change for 22.11, isn't it? (notably I'm using it in nixos-hardware)
