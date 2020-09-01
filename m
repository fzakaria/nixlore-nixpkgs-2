From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: unbreak
Date: Tue, 01 Sep 2020 20:15:01 +0000
Message-ID: <96883.c685106799@nixpkgs.nixlore.dev>
In-Reply-To: <96883@nixpkgs.nixlore.dev>
References: <96883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96883#issuecomment-685106799
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I can't reproduce:
```
https://github.com/NixOS/nixpkgs/pull/96883
2 packages built:
python37Packages.cirq python38Packages.cirq
```

I've had trouble with that test before, the failures I've seen were machine precision-ish issues (0.750...2 != 0.75). I can add that patch/test disable if you'd like.
