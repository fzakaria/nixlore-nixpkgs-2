From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hatch-jupyter-builder: don't depend on hatch
Date: Wed, 01 Mar 2023 21:16:53 +0000
Message-ID: <219039.c1450859364@nixpkgs.nixlore.dev>
In-Reply-To: <219039@nixpkgs.nixlore.dev>
References: <219039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219039#issuecomment-1450859364
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation?

hatch was broken on python-updates which caused some python311 packages to fail. I wondered why cause hatch is built using python310.
