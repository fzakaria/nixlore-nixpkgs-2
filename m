From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Sat, 25 Mar 2023 02:36:56 +0000
Message-ID: <222423.c1483688859@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1483688859
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand using flakes is the standard way to support fully reproducible distinct environments, but, in scaled environments (think enterprise with 100s of users), it's convenient to have a few R/package snapshots built into a single derivation, even if it means each one is a bit larger. In that scenario, shared dependencies are actually convenient because it avoids multiple versions of java and other stuff. Anyways, I'm open to doing something else, but this approach seemed easy.
