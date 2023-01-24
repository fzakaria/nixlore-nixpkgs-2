From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-probability: 0.15.0 -> 0.19.0
Date: Tue, 24 Jan 2023 13:03:18 +0000
Message-ID: <212421.c1401914500@nixpkgs.nixlore.dev>
In-Reply-To: <212421@nixpkgs.nixlore.dev>
References: <212421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212421#issuecomment-1401914500
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tensorflow is broken on master so I've based this on an older commit, I'll rebase it after I've tested it. The changes include some changes to make it build on darwin, even though `dm-tree` is marked as broken. If I disable the imports check `dm-tree` builds and then `tensorflow-probability` builds too but I don't know enough about python to fix the imports check on darwin for `dm-tree` so I left it as is.
