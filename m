From: "everlanes" <everlanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/roundcube: fix remote postgresql server
Date: Sun, 23 Apr 2023 11:21:34 +0000
Message-ID: <227782.c1519040307@nixpkgs.nixlore.dev>
In-Reply-To: <227782@nixpkgs.nixlore.dev>
References: <227782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227782#issuecomment-1519040307
X-GitHub-Login: everlanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I created a pull request for the issue #215986

Extracting the password should honour escaped characters.
Also fixed an issue with service startup sequence.
