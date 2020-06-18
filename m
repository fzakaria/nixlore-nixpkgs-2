From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.geojson: unmark as broken
Date: Thu, 18 Jun 2020 10:20:52 +0000
Message-ID: <90677.c645927058@nixpkgs.nixlore.dev>
In-Reply-To: <90677@nixpkgs.nixlore.dev>
References: <90677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90677#issuecomment-645927058
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've said it in the past but let this be one more datapoint in the discussion: Having to unmark packages annoys me (as a contributor) more than seeing a broken package fail every time I want to use it.

It’s mostly for the hydra tbh; otherwise it would have to try to build every broken package every time somebody pushes a commit to nixpkgs.
