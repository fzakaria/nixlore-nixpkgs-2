From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:17:54 +0000
Message-ID: <107768.c751533360@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751533360
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@Petunia:/tmp/nixpkgs-107768/bash-completion]# ls test/fixtures/_get_cword/
ääää§  sea  seb  sec
```

perhaps Git's codeload service doesn't handle this weird character business correctly, and creates an invalid .zip, whereas git is faithfully handling the names?
