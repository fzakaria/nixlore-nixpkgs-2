From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: make dependency on systemd conditional
Date: Thu, 04 May 2023 12:36:18 +0000
Message-ID: <229541.c1534702891@nixpkgs.nixlore.dev>
In-Reply-To: <229541@nixpkgs.nixlore.dev>
References: <229541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229541#issuecomment-1534702891
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlikely. This change keeps everything in $out, it does not split systemd files to separate derivation.
