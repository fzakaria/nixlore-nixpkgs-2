From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sat, 20 Jun 2020 19:54:29 +0000
Message-ID: <89806.c647038932@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647038932
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Sure, should I follow [NixOS / Making patches](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) docs to do that? I.e. something along the lines of:

```
$ git clone https://github.com/Ma27/nixpkgs --branch citrix-workspace --single-branch /tmp/nixpkgs
$ sudo nixos-rebuild test -I nixpkgs=/tmp/nixpkgs --fast
```
