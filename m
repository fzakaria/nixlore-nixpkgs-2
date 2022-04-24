From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] prometheus-nextcloud-exporter: 0.4.0 -> 0.5.1
Date: Sun, 24 Apr 2022 22:24:39 +0000
Message-ID: <169928.c1107929954@nixpkgs.nixlore.dev>
In-Reply-To: <169928@nixpkgs.nixlore.dev>
References: <169928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169928#issuecomment-1107929954
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not sure if we have any policy on this, but it's always hard to strike a balance between "this is somehow minimally backwards incompatible" vs. "this fixes a (DoS) vulnerability".
Especially since we don't know who uses this and how.
