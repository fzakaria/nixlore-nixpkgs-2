From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80.packages.php-parallel-lint: Fix build
Date: Mon, 14 Nov 2022 22:38:31 +0000
Message-ID: <201072.c1314501732@nixpkgs.nixlore.dev>
In-Reply-To: <201072@nixpkgs.nixlore.dev>
References: <201072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201072#issuecomment-1314501732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to fix it more properly, see the commit message.

Though ideally we would move box out of `php.packages` (e.g. into top-level) so that we do not need to deal with multiple versions, most of which do not work.
