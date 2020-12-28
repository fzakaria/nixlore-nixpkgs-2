From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:15:34 +0000
Message-ID: <107768.c751533044@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751533044
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, I can clone the repo itself:

```
mseeger@mseeger-mbp Downloads % git clone https://github.com/scop/bash-completion.git
Cloning into 'bash-completion'...
remote: Enumerating objects: 75, done.
remote: Counting objects: 100% (75/75), done.
remote: Compressing objects: 100% (65/65), done.
remote: Total 36534 (delta 25), reused 19 (delta 9), pack-reused 36459
Receiving objects: 100% (36534/36534), 5.59 MiB | 6.85 MiB/s, done.
Resolving deltas: 100% (27787/27787), done.
```

I wonder if there's some sort of zip issue?
