From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 0.1.1 -> 0.2.0
Date: Tue, 04 Jul 2023 16:00:39 +0000
Message-ID: <241415.r1513146892@nixpkgs.nixlore.dev>
In-Reply-To: <241415@nixpkgs.nixlore.dev>
References: <241415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241415#pullrequestreview-1513146892
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @mustafasegf, welcome to nixpkgs and thanks for your contribution.

Looking at the ofbord build failure logs, it seems like the package definition is missing some sort of `export HOME=$(mktemp -d)` in some step. There are many examples in nixpkgs of that. 

Let me know if you need more guidance.
