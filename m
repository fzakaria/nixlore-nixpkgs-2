From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Mon, 21 Jun 2021 10:39:51 +0000
Message-ID: <108824.c864929307@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-864929307
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if the patches proposed by @eliasp work, we need to weigh the effort of maintaining them with the drawbacks of the simple wrapper solution and wrapping both kmail and kontact separately.

Do you think your patches also work on other distros and are thus upstreamable? Because then this might be a clear reason to adopt that approach.
