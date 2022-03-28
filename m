From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Mon, 28 Mar 2022 13:49:23 +0000
Message-ID: <164116.c1080676869@nixpkgs.nixlore.dev>
In-Reply-To: <164116@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#issuecomment-1080676869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need this update in 22.05 or else we won't be on a supported release. https://doc.powerdns.com/authoritative/appendices/EOL.html

We also need to upgrade to 4.6.1 to fix https://blog.powerdns.com/2022/03/25/security-advisory-2022-01-for-powerdns-authoritative-server-4-4-2-4-5-3-4-6-0-and-powerdns-recursor-4-4-7-4-5-7-4-6-0/.
