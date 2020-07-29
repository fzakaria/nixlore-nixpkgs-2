From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] istioctl: bundle charts
Date: Wed, 29 Jul 2020 10:42:00 +0000
Message-ID: <94164.c665589348@nixpkgs.nixlore.dev>
In-Reply-To: <94164@nixpkgs.nixlore.dev>
References: <94164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94164#issuecomment-665589348
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looks like something's wrong, the bundled manifests refer to istiod from `gcr.io/istio-testing/pilot:latest`.rather than `docker.io/istio/pilot:1.6.5` like the official builds...
