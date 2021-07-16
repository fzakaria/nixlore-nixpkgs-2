From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.0.7 -> 3.0.8
Date: Fri, 16 Jul 2021 11:29:45 +0000
Message-ID: <130365.c881379470@nixpkgs.nixlore.dev>
In-Reply-To: <130365@nixpkgs.nixlore.dev>
References: <130365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130365#issuecomment-881379470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version primarily fixes one bug in KSK rollover when the old key is removed early if automatic KSK submission is enabled and DNSKEY TTL is lower than the corresponding DS TTL in the parent zone.  Affected versions are 3.0.6 and 3.0.7.
