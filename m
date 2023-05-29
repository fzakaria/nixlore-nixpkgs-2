From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Mon, 29 May 2023 05:06:03 +0000
Message-ID: <233301.c1566552497@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1566552497
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that I suggested to include this on 23.05, should this PR be split? Or is it possible to backport only the refactor?

I think we can backport the whole thing including the addition of 29. It's perfectly fine to include a pre-release under a separate attribute.
On that topic we should also add an `emacsPgtk` attribute to nixpkgs.
