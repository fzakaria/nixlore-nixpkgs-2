From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.9.0 -> 2023.9.3
Date: Sun, 15 Oct 2023 04:40:24 +0000
Message-ID: <260699.c1763269862@nixpkgs.nixlore.dev>
In-Reply-To: <260699@nixpkgs.nixlore.dev>
References: <260699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260699#issuecomment-1763269862
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Please **do not merge yet** due to https://github.com/bitwarden/clients/issues/6560. While downgrading electron to 25 “works”, app segfaults on quit which seems bad.~~

They released 2023.9.3, it still segfaults on exit so I guess that’s “expected behavior” for now while they fix more things.
