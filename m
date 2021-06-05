From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 04:35:40 +0000
Message-ID: <125600.c855181954@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855181954
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it is not mounting /dev/binderfs for me. I'm trying to figure out, but you could make it a mount unit required by the container-manager like here.  https://github.com/NixOS/nixpkgs/pull/102341/files#diff-b05067fd6d27b2c89be023bde744ecaab904222a09a136d004f9e5c5148fe966R81-R87
