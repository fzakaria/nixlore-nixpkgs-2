From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: strip away BUILDCONFIG, reduce runtime closure size by ~20%
Date: Wed, 26 Jul 2023 10:38:42 +0000
Message-ID: <245361.c1651524428@nixpkgs.nixlore.dev>
In-Reply-To: <245361@nixpkgs.nixlore.dev>
References: <245361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245361#issuecomment-1651524428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, because of the QT variant a few more dev outputs are needed already, but that isn't something I'll investigate. Instead, I'd just skip the `disallowedRequisites` for `libreoffice-qt` and keep it for the non-QT variants to make sure we don't miss a new buildconfig-like closure bloat in the future.

Already prepared a patch locally, currently building all variants, a PR will follow...
