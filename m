From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 02:34:53 +0000
Message-ID: <219906.r1327540524@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#pullrequestreview-1327540524
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the services should really have some proper hardening applied (cf `systemd-analyze security`) since they're likely to be juicy targets.
