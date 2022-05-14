From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Sat, 14 May 2022 12:53:49 +0000
Message-ID: <172569.c1126711378@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#issuecomment-1126711378
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is copying to the store. I meant something like `runCommand "whatever" {} "ln -s /etc/resolv.conf $out"`

(also, it looks like GitHub nondeterministically eats email replies)
