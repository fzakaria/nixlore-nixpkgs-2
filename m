From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Mon, 15 Nov 2021 15:05:44 +0000
Message-ID: <145968.c969000838@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-969000838
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reopening, as python3.withPackages is inside Nixpkgs. I'm somewhat surprised that it doesn't ignoreCollisions.

That's on purpose, so we can find packaging mistakes.

The version bump 214033c0840d2fe5e1294ac8bbb55af2bb87b39d introduced the regression.

Upstream https://github.com/jupyter/nbclient/pull/173#issuecomment-968292909
