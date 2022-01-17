From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package conflict: python packages & docker-compose
Date: Mon, 17 Jan 2022 17:12:05 +0000
Message-ID: <155373.c1014747668@nixpkgs.nixlore.dev>
In-Reply-To: <155373@nixpkgs.nixlore.dev>
References: <155373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155373#issuecomment-1014747668
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I suppose this still is an issue...?

Nope, it is not. In your first case you were relying on build hooks to set up the environment, and they can't handle mixing Python versions, hence the `withPackages` method.
