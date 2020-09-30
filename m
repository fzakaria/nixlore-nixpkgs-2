From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: 1.8.0 -> 1.10.1
Date: Wed, 30 Sep 2020 19:32:01 +0000
Message-ID: <98410.c701598566@nixpkgs.nixlore.dev>
In-Reply-To: <98410@nixpkgs.nixlore.dev>
References: <98410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98410#issuecomment-701598566
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`parse_correct_host_addresses` still fails in 1.10.1 when sandboxed due to the network being unavailable. Your latest commit shouldn't be removing that skip flag.
