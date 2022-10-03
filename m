From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Mon, 03 Oct 2022 12:11:42 +0000
Message-ID: <193081.c1265350165@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1265350165
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it also looks in /lib next to /usr/lib it should work I think. 

it does indeed.
https://github.com/systemd/systemd/blob/v251/src/portable/portable.c#L231-L233

note that some of the default unit files might not fully work since systemd-portabled augments them with "profiles" like https://github.com/systemd/systemd/blob/main/src/portable/profile/default/service.conf

I'll see what I can do
