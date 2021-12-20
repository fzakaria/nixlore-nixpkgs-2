From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic: introduce shellDryRun
Date: Mon, 20 Dec 2021 14:15:05 +0000
Message-ID: <151371.c997962135@nixpkgs.nixlore.dev>
In-Reply-To: <151371@nixpkgs.nixlore.dev>
References: <151371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151371#issuecomment-997962135
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think about the checktime vs runtime difference for failglob, it might not be that useful.

Regarding failglob discussion. I'm trying to enable failglob for stdenv, and there are 22 failures spotted so far, and possibly quite a bit left https://github.com/NixOS/nixpkgs/pull/142860 . Hopefully this is in by default sometimes in the future.
