From: "alx-alexpark" <alx-alexpark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PACKAGE REQUEST] Sharenix
Date: Sat, 02 Oct 2021 16:52:01 +0000
Message-ID: <139894.c932783052@nixpkgs.nixlore.dev>
In-Reply-To: <139894@nixpkgs.nixlore.dev>
References: <139894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139894#issuecomment-932783052
X-GitHub-Login: alx-alexpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What i got so far
```
{ stdenv, fetchurl }:

stdenv.mkDerivation {
  name = "sharenix";
  src = fetchurl {
    url = "https://github.com/Francesco149/sharenix/releases/download/0.12.0a/sharenix-x86_64.tar.xz";
    sha256 = "c238bc06cd85d174b57c00c02f574902aead98a162fafb24bfbaaaac3058fd13";
  };
}

```
