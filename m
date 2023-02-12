From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add some key reverse dependencies to passthru.tests
Date: Sun, 12 Feb 2023 07:32:37 +0000
Message-ID: <215868.r1294664833@nixpkgs.nixlore.dev>
In-Reply-To: <215868@nixpkgs.nixlore.dev>
References: <215868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215868#pullrequestreview-1294664833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`ngtcp2-gnutls` will probably always be in closure of `knot-resolver`, but it still makes sense to list it explicitly.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
