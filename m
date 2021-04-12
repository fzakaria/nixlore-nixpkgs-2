From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 17:58:12 +0000
Message-ID: <119232.c818010809@nixpkgs.nixlore.dev>
In-Reply-To: <119232@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#issuecomment-818010809
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to go to staging because it causes a lot of rebuilds which would prevent the `nixos-unstable` channel from advancing. We use staging to stabilize big rebuilds before merging it into master to prevent this. This allows us to for example quickly get critical security fixes into the channels our users depend on.

<https://nixos.org/manual/nixpkgs/stable/#submitting-changes-staging-branch>
