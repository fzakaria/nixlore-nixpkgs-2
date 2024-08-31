From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Sat, 31 Aug 2024 07:59:40 +0000
Message-ID: <256296.c2322820730@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-2322820730
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * @alyssais, since you are the code owner of `/lib/licenses.nix`, your work will be affected, as more changes to package licensing and/or the general licensing infrastructure will have to go through staging. Are you ok with this?

That's fine by me.  There's a lot to improve about licenses.nix, but that work isn't exactly happening fast, so it's fine for it to go through staging.  I wouldn't want to commit to the format of licenses in drv files being stable though, unless all that's written is a SPDX identifier.
