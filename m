From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scientifica: init at 2.1
Date: Wed, 03 Feb 2021 19:27:58 +0000
Message-ID: <111569.c772760999@nixpkgs.nixlore.dev>
In-Reply-To: <111569@nixpkgs.nixlore.dev>
References: <111569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111569#issuecomment-772760999
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fortuneteller2k Why the change from pname and version to just name, and version in a let block? I think nixpkgs prefers pname, you should change that back.
> 
> 
> 
> Also I like this font, what is the status of this, waiting on a re-review?

It's waiting on a re-review.

I used `name` because `fetchurl` doesn't let me use `pname` and `version`.
