From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 09:39:34 +0000
Message-ID: <113661.c859451211@nixpkgs.nixlore.dev>
In-Reply-To: <113661@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#issuecomment-859451211
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preds` seem redundant to me since they just give a name to already existing operators. It's more idiomatic to use the operators (e.g. `p x && q y`, not `(union p q) x`).
