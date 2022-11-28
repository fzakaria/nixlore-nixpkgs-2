From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 11:31:32 +0000
Message-ID: <203428.c1328926108@nixpkgs.nixlore.dev>
In-Reply-To: <203428@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#issuecomment-1328926108
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this will fix CVE-2022-0391 (see https://github.com/ActiveState/cpython/commit/8c70fb47fee85eb8ea926aa3a2ae57a11c04b006), that was not fixed in #203362, so we should merge it ASAP if this is the way we want to go.
