From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Sun, 16 Jan 2022 02:37:38 +0000
Message-ID: <154751.c1013798171@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#issuecomment-1013798171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, applying the aliases on top of the scope is really ugly too. And so is the splicing code.
Maybe the best option is really just biting the bullet and moving everything under `gnome` into the top-level.
