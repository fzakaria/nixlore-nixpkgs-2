From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: remove dependency on libmongo-client
Date: Sat, 30 Dec 2023 15:18:07 +0000
Message-ID: <243963.r1799565886@nixpkgs.nixlore.dev>
In-Reply-To: <243963@nixpkgs.nixlore.dev>
References: <243963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243963#pullrequestreview-1799565886
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper fix would be to drop libmongo-client treewide (which is already done in 23.11).
