From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: provision data directory only before service begins
Date: Tue, 14 Jul 2020 18:41:49 +0000
Message-ID: <93001.c658346981@nixpkgs.nixlore.dev>
In-Reply-To: <93001@nixpkgs.nixlore.dev>
References: <93001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93001#issuecomment-658346981
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't break any existing installs, the fact that dataDir isn't provisioned any more only covers new installations (and it's documented in the description), so this is fine :-)
