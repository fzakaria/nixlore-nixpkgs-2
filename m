From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Thu, 21 Jul 2022 19:57:18 +0000
Message-ID: <180988.c1191877314@nixpkgs.nixlore.dev>
In-Reply-To: <180988@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#issuecomment-1191877314
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force push was to address the formatting issue identified by @SuperSandro2000 regarding the description. No other changes were introduced.

Regarding vulkan-tools, it needs Xcode to build unfortunately. The demo programs require `ibtool`. There is an open source version in nixpkgs, but it’s not capable of parsing the files correctly. The resulting applications crash at startup.
