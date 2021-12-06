From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_13: init at 1.13.0
Date: Mon, 06 Dec 2021 23:23:51 +0000
Message-ID: <148619.c987354201@nixpkgs.nixlore.dev>
In-Reply-To: <148619@nixpkgs.nixlore.dev>
References: <148619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148619#issuecomment-987354201
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, sorry about that.
upstream seems to be using 1.9 https://git.pleroma.social/pleroma/pleroma/-/blob/develop/elixir_buildpack.config
perhaps it would be better to fix the elixir version for pleroma ?
I'm leaning towards sensitive packages fixing the version to not delay upgrades.
