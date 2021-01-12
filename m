From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.tmpOnTmpfs fails to mount
Date: Tue, 12 Jan 2021 15:31:38 +0000
Message-ID: <109118.c758736700@nixpkgs.nixlore.dev>
In-Reply-To: <109118@nixpkgs.nixlore.dev>
References: <109118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109118#issuecomment-758736700
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR Until a proper fix, add this to your configuration.nix:

    systemd.additionalUpstreamSystemUnits = "tmp.mount";
