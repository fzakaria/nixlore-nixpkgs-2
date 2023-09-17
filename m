From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/machine-info: init
Date: Sun, 17 Sep 2023 18:22:52 +0000
Message-ID: <253451.c1722535876@nixpkgs.nixlore.dev>
In-Reply-To: <253451@nixpkgs.nixlore.dev>
References: <253451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253451#issuecomment-1722535876
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Parts of the descriptions of the options are copied verbatim from the systemd website. While I do not think that is a huge problem, it may formally violate freedesktop.org's copyright, specially because it is not marked as a copy. I could not find a license for their homepage text, but we would republish the text there under the MIT license.

Wrt copyright: `SPDX-License-Identifier: LGPL-2.1-or-later`.
https://github.com/systemd/systemd/blob/23bef849d917f6c0abc82cd795a5622df6494903/man/machine-info.xml#L4C6-L4C48

>I would recommend to change the wording a bit and link to their home page for a detailed description.

I’m not a lawyer and I don’t know much about (L)GPL terms for documentation as opposed to software, but I assume that reworded docs would still be a derivative work (and thus subject to the license)?

Perhaps a short description (that is not verbatim copy) with a link is a reasonable option here.
