From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Requires shares to be mounted
Date: Tue, 29 Sep 2020 11:16:49 +0000
Message-ID: <99065.c700636243@nixpkgs.nixlore.dev>
In-Reply-To: <99065@nixpkgs.nixlore.dev>
References: <99065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99065#issuecomment-700636243
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm seems to be making sense to me, though I'm wondering: Why don't we do it for every service that uses a certain directory to do something? I wouldn't expect the service to be taking care of that for me, in case I use non trivial `fileSystems`. For the record, you could use exactly this logic in your own `configuration.nix` and not rely on this patch.
