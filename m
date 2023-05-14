From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Sun, 14 May 2023 18:00:58 +0000
Message-ID: <231502.c1546962172@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#issuecomment-1546962172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hardcodes sha256 crypt and the managed slapd crash loops otherwise.
