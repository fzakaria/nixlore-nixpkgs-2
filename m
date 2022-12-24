From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Sat, 24 Dec 2022 01:31:00 +0000
Message-ID: <188843.c1364432907@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#issuecomment-1364432907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this would need `DJANGO_SUPERUSER_PASSWORD` to be set as an env var, it would make sense that this project is refactored to use an EnvironmentFile that the user provides, otherwise the secret would be in plaintext. Do other Django apps handle this problem like this?

Environment and EnvironmentFile aren ot exclusive and can both be used at the same time.



> I can have a stab at that in a separate PR, if that's something @phaer agrees with. Although it would be a breaking change.

Feel free to create one. I can review and merge it.
