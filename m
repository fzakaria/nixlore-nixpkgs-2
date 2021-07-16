From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package mod_tls for apache httpd
Date: Fri, 16 Jul 2021 20:42:54 +0000
Message-ID: <129787.c881706990@nixpkgs.nixlore.dev>
In-Reply-To: <129787@nixpkgs.nixlore.dev>
References: <129787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129787#issuecomment-881706990
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we need to package https://github.com/ctz/rustls first because `mod_tls` requires it.
I'm new to nix packaging but what I understand is that if your package depends on another source it would be best to add that to nixpkgs so you can easily consume it via `buildInputs`.
