From: "h33p" <h33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: syncthing: add support for untrusted folders
Date: Sun, 15 Sep 2024 20:18:59 +0000
Message-ID: <121286.c2351778910@nixpkgs.nixlore.dev>
In-Reply-To: <121286@nixpkgs.nixlore.dev>
References: <121286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121286#issuecomment-2351778910
X-GitHub-Login: h33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a draft PR https://github.com/NixOS/nixpkgs/pull/342138 that's up-to-date. Works already, but more work is needed.

Not sure how applicable it is to change the type of `devices`, but the current way where it's a list of strings is relatively clunky and differs from syncthing's structure. But that can be changed.
