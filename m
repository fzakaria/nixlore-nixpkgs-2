From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Thu, 31 Mar 2022 15:47:06 +0000
Message-ID: <166502.c1084769711@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#issuecomment-1084769711
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @wentasah's suggestion in https://github.com/NixOS/nixpkgs/issues/166499 is better: Not reexecing when the platform of the local system is different than the remote system.
