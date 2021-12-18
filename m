From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:49:58 +0000
Message-ID: <149532.c997237806@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-997237806
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turning them into links sounds like a good idea. the manpage build currently renders links in bold red, if we set the link text to something like `pkgs.<attribute name>` and dropped the package metadata we'd get a nice html manual and the manpage would be sufficient to look up information. does that sound sensible?
