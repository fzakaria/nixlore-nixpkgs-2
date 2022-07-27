From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 1.8-988 -> 1.8-1021
Date: Wed, 27 Jul 2022 18:24:37 +0000
Message-ID: <183113.r1053018139@nixpkgs.nixlore.dev>
In-Reply-To: <183113@nixpkgs.nixlore.dev>
References: <183113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183113#pullrequestreview-1053018139
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it maybe be better to switch this to overlay-style `mkDerivation`? Ideally it would be easier to override just the hash of the source so the proper URL can be generated with the function but... yeah. Just a thought, maybe what you did here is best given the current limitations of things.
