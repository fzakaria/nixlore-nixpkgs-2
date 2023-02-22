From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Wed, 22 Feb 2023 16:45:37 +0000
Message-ID: <216826.c1440402531@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1440402531
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just to make it clear. Things left to do are:

* improve the commit message with the NEWS from systemd v253
* add a note in the release notes about a preference for `nixes-rebuild boot` rather than `nixes-rebuild switch` - since in some rare cases `switch` might fail.
