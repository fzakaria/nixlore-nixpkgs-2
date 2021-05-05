From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Wed, 05 May 2021 22:10:11 +0000
Message-ID: <121791.c833080344@nixpkgs.nixlore.dev>
In-Reply-To: <121791@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#issuecomment-833080344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively to this, we could have an option `execGroupOnly` which takes a string as an argument, denoting the group whose members only may run sudo.
