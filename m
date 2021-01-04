From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 16:30:34 +0000
Message-ID: <108309.c754076580@nixpkgs.nixlore.dev>
In-Reply-To: <108309@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#issuecomment-754076580
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why once of the sudden do we need to disable backends? Can we just build them all and be done? The package is really overengineered right now.

Closure size, for instance: disabling GIF and SVG, which are rarely used, saves about 20MB, TIFF saves 40MB, and more for others. 

imv is a very minimal image viewer and was designed to have optional backends, so it's should definitely be a feature of the package.
