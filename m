From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.38.1 -> 2.38.2
Date: Sat, 05 Nov 2022 13:33:49 +0000
Message-ID: <199693.c1304547816@nixpkgs.nixlore.dev>
In-Reply-To: <199693@nixpkgs.nixlore.dev>
References: <199693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199693#issuecomment-1304547816
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've always gone straight through master for webkitgtk security releases. IMO based on the CVE severity and scope we should do so here too - but I don't know how that interacts with the release schedule. RCE and information disclosure seems serious enough to prioritize this.
