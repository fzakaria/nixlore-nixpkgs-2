From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay.src: fix sha256
Date: Thu, 06 Jan 2022 04:49:17 +0000
Message-ID: <153560.c1006282516@nixpkgs.nixlore.dev>
In-Reply-To: <153560@nixpkgs.nixlore.dev>
References: <153560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153560#issuecomment-1006282516
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that the failure is related to the boost bump #151469, please feel free to open a PR to pin boost to 1.69 (or any working version) or pull upstream fixes (if any). Anyway this is not related to this PR so I will just merge this.
