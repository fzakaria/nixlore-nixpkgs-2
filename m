From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 22:47:21 +0000
Message-ID: <201859.c1328358909@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328358909
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try to work in adding the patches[...]

Done: https://github.com/NixOS/nixpkgs/pull/203362

Targeting `staging`, so it would make this PR obsolete once merged (it fixes all CVEs listed in this PR). I still think deprecating `python27` in unstable should be done, but I think we can do it in another way.
