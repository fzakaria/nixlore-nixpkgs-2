From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 15:13:04 +0000
Message-ID: <161815.r1227814812@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#pullrequestreview-1227814812
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would advise keeping the legacy options for a release cycle, while deprecating them.
Then, we can proceed to remove them.

I don't know how many NixOS users of slurm are out there, but I think it would be annoying to find out about if some of them do not read the release notes.
