From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Tue, 30 Nov 2021 12:23:28 +0000
Message-ID: <146011.c982586491@nixpkgs.nixlore.dev>
In-Reply-To: <146011@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#issuecomment-982586491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the "user" should be for the nncp-daemon. My thought was that if there is a spool directory that can be modified by both a service and normal users then a non-dynamic user is appropriate, but systemd complains that using `nobody` is unsafe (but using `root` is fine).
