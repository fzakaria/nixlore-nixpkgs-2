From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LBRY will not start because of permission error
Date: Fri, 02 Jul 2021 12:43:18 +0000
Message-ID: <119933.c872969177@nixpkgs.nixlore.dev>
In-Reply-To: <119933@nixpkgs.nixlore.dev>
References: <119933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119933#issuecomment-872969177
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem, and @yisraeldov's command fixes it:
```
chmod a+wrx ~/.local/share/lbry/lbryum/lbc_mainnet/headers
```

Not sure how to fix the installation since it's a file in user folder...
