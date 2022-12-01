From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 5.1.59 -> 8.0.31
Date: Thu, 01 Dec 2022 16:30:30 +0000
Message-ID: <203662.c1334033743@nixpkgs.nixlore.dev>
In-Reply-To: <203662@nixpkgs.nixlore.dev>
References: <203662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203662#issuecomment-1334033743
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse So I don't think we can backport it to 22.11, except if we are certain it will not cause backward compat breakages.

All we can do is mark mysql_jdbc as knownVulnerabilities in 22.11 I think?
