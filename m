From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 00:18:10 +0000
Message-ID: <107768.c751533400@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751533400
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh:

Not happy:
```
curl -L https://github.com/scop/bash-completion/archive/2.11.zip > 2.11.zip && unzip 2.11.zip
```

Happy:
```
curl -L https://github.com/scop/bash-completion/archive/2.11.tar.gz > 2.11.tar.gz && tar zfxv 2.11.tar.gz
```

I guess I'm still not 100% sure that the tarball works in terms of "has all the files", but at least it doesn't error out :)
