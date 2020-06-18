From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 18 Jun 2020 13:24:57 +0000
Message-ID: <89572.c646015114@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-646015114
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR I dropped my idea of checking the config at build time, because `unbound-checkconf` tries to check if the chroot directory exists, if the trust anchor file exists, if the TLS certifs exists, and that would just be too much hacks to replace those in the file to check.
