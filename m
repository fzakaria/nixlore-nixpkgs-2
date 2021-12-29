From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.4.10 -> 3.6.1
Date: Wed, 29 Dec 2021 14:10:55 +0000
Message-ID: <152520.c1002613019@nixpkgs.nixlore.dev>
In-Reply-To: <152520@nixpkgs.nixlore.dev>
References: <152520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152520#issuecomment-1002613019
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can confirm that the package builds with the `wmem` code removed. (line 73 remove  `wmem`  and completely remove line 78)
