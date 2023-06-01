From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdns: 4.7.4 -> 4.8.0
Date: Thu, 01 Jun 2023 18:09:19 +0000
Message-ID: <235415.r1456037407@nixpkgs.nixlore.dev>
In-Reply-To: <235415@nixpkgs.nixlore.dev>
References: <235415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235415#pullrequestreview-1456037407
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just add a minor comment... since we are manually upgrading the derivation, I would have changed it and used the `finalAttrs` pattern.
