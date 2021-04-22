From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: use lib.optional
Date: Thu, 22 Apr 2021 09:14:57 +0000
Message-ID: <120179.r641965017@nixpkgs.nixlore.dev>
In-Reply-To: <120179@nixpkgs.nixlore.dev>
References: <120179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120179#pullrequestreview-641965017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is more common in nixpkgs to use ``++ lib.optional true package`` instead of ``[(lib.optional true package)]``.
