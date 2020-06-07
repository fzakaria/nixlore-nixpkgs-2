From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: 1.0.17 -> 20.03.3
Date: Sun, 07 Jun 2020 07:52:45 +0000
Message-ID: <89642.c640173329@nixpkgs.nixlore.dev>
In-Reply-To: <89642@nixpkgs.nixlore.dev>
References: <89642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89642#issuecomment-640173329
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I would suggest we keep this as 1.2.5, and I can patch over your shell completion fixes and update my PR to add dgraph_20_03 as a separate package - there might be breaking changes from v1->v20, and it makes sense to keep the default at 1.2.5
