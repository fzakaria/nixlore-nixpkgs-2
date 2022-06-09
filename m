From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 16:03:05 +0000
Message-ID: <177036.c1151324209@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036#issuecomment-1151324209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, makes sense. How about only setting `cmakeDir=$src` if `$src` is defined?

`src` will be defined, it will just be a tarball in the Nix store.
