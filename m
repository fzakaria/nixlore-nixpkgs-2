From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust `wasm32-unknown-unknown` backend
Date: Wed, 14 Oct 2020 02:46:51 +0000
Message-ID: <89426.c708120910@nixpkgs.nixlore.dev>
In-Reply-To: <89426@nixpkgs.nixlore.dev>
References: <89426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89426#issuecomment-708120910
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephank how do you use wasm-pack currently? I have an error where `wasm-pack` cannot find directory.

after  running `ldd $(type wasm-pack)`, I got the following error:
```
wasm-pack:
ldd: ./wasm-pack: $No such file or directory
is:
ldd: ./is: $No such file or directory
```
