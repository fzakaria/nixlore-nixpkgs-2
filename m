From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sat, 03 Sep 2022 11:14:58 +0000
Message-ID: <188086.c1236098494@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1236098494
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaeladler your approach sounds very interesting. Maybe it could be added to home-manager (if there are some missing abstractions that would be helpful).

Regarding @the-argus' comment:

> I don't know but I imagine ungoogled is a little more stable in terms of number of potentially breaking releases.

Not really, I fear. It's basically just Chromium + some extra patches and code stripping.

> I could update this PR so that the patch only applies to ungoogled chromium.

Thanks for the offer. It's better if we keep our changes between the two to a minimum though.
