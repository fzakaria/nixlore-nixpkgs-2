From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quarto for darwin
Date: Mon, 28 Aug 2023 12:35:39 +0000
Message-ID: <251957.c1695621869@nixpkgs.nixlore.dev>
In-Reply-To: <251957@nixpkgs.nixlore.dev>
References: <251957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1695621869
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so `tar tzf` on the archive for darwin returns:

```
tar tzf quarto-1.2.475-macos.tar.gz 
./
./bin/
./share/
and then a long list of files
```

while on linux it returns:

```
quarto-1.2.475/
quarto-1.2.475/bin/
many files and then
quarto-1.2.475/share/

many files
```

so there's a top-level folder for the linux archive, but not for the macOS one, which I guess is the source of the problem.
