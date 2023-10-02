From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlnet: ocamlrpcgen executable broken
Date: Mon, 02 Oct 2023 10:11:26 +0000
Message-ID: <258365.c1742747713@nixpkgs.nixlore.dev>
In-Reply-To: <258365@nixpkgs.nixlore.dev>
References: <258365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258365#issuecomment-1742747713
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible fix -- add
```
dontStrip = true;
```
to ocamlnet
