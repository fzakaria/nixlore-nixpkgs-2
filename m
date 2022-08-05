From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: didyoumean: 1.1.0 -> 1.1.3
Date: Fri, 05 Aug 2022 09:09:08 +0000
Message-ID: <184088.c1206224078@nixpkgs.nixlore.dev>
In-Reply-To: <184088@nixpkgs.nixlore.dev>
References: <184088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184088#issuecomment-1206224078
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @winterqt explained, we need to add

```nix
, installShellFiles
```

at the top of the file.
