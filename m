From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Thu, 19 Jan 2023 17:18:05 +0000
Message-ID: <210812.c1397333579@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#issuecomment-1397333579
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unclear to me why we need to re-invoke append-initrd-secrets for old generations though.

Fair point, in this way it's neither fully stateless nor stateful.
