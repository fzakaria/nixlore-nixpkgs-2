From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vscode-with-extensions: allow extensions from user home
Date: Sat, 25 Dec 2021 11:21:14 +0000
Message-ID: <151219.c1001006044@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219#issuecomment-1001006044
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok now:

1. I've put the mountPosition parameter that indicates the position of the mount point compared to the home directory
2. darwin now defaults to none, ie not mounting anything ( like before this pr)
