From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix build on darwin (#107768)
Date: Mon, 28 Dec 2020 16:31:51 +0000
Message-ID: <107813.c751776217@nixpkgs.nixlore.dev>
In-Reply-To: <107813@nixpkgs.nixlore.dev>
References: <107813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107813#issuecomment-751776217
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  noticed that this derivation caused issues on the last merge: https://github.com/NixOS/nixpkgs/pull/101028

I'm trying to run nixpkgs-review, but that might not finish for a while...

macOS:
```
[0/1699 built, 1854/3460 copied (10789.7/25415.3 MiB), 2430.0/7720.6 MiB DL] 
```

Linux:
```
[0/14753 built, 1/156/14619 copied (1424.5/161995.0 MiB), 1253.8/69348.2 MiB DL]
```

I'll run one that just builds bash-completion.
