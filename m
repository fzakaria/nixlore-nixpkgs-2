From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: set -DNS_PTR_LE_32=1 if isILP32
Date: Mon, 02 Jan 2023 02:12:20 +0000
Message-ID: <208698.c1368610744@nixpkgs.nixlore.dev>
In-Reply-To: <208698@nixpkgs.nixlore.dev>
References: <208698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208698#issuecomment-1368610744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The string-pasting whitespace situation to avoid rebuilds is kind of hacky.  #208704 cleans that up, but causes a mass-rebuild, so it targets `staging`.  If this merges to master I will undraftify #208704.
