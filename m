From: "triska" <triska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Sun, 13 Nov 2022 21:53:43 +0000
Message-ID: <201054.c1312831445@nixpkgs.nixlore.dev>
In-Reply-To: <201054@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#issuecomment-1312831445
X-GitHub-Login: triska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does `openssl` still appear in `Cargo.toml` in the upgraded version? It does not appear in the `Cargo.toml` that ships with Scryer&nbsp;Prolog. One of the features of the new release is that it eliminates the dependency on OpenSSL.
