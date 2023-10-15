From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Sun, 15 Oct 2023 09:46:43 +0000
Message-ID: <256516.c1763337574@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#issuecomment-1763337574
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @natsukium, this is very good feedback. I expect it will require lots more work, since there are several new python libraries I would need to include, but I did indeed notice that `mkPoetryApplication` was not really used elsewhere in `nixpkgs`, and the reasoning for this makes sense.
