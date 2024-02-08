From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapserver module fails after nixos-upgrade
Date: Thu, 08 Feb 2024 19:33:32 +0000
Message-ID: <202875.c1934809193@nixpkgs.nixlore.dev>
In-Reply-To: <202875@nixpkgs.nixlore.dev>
References: <202875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202875#issuecomment-1934809193
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `snapserver` needs `nscd` to be running.
