From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Tue, 21 Dec 2021 20:16:31 +0000
Message-ID: <150880.c999066391@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-999066391
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This branch](https://github.com/toonn/nixpkgs/tree/xnu-cmds-bump) has an attempt to bump network_cmds to 10.13.6 if you really want to look into it. Note that it bumps XNU so it's not really fit for merging into master probably.

@kubukoz, were you building with openssl_1_0_2 or did you override the argument, for me it doesn't build with any other openssl?
