From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages: Don't build broken packages on hydra
Date: Thu, 22 Jul 2021 15:24:00 +0000
Message-ID: <131089.c885001757@nixpkgs.nixlore.dev>
In-Reply-To: <131089@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089#issuecomment-885001757
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something but shouldn't broken packages not be built by hydra by default?

@sternenseemann probably knows better. It seems that our having set some packages broken didn't prevent them from being built.
