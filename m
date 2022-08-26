From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: fix build
Date: Fri, 26 Aug 2022 14:15:25 +0000
Message-ID: <188350.r1087028055@nixpkgs.nixlore.dev>
In-Reply-To: <188350@nixpkgs.nixlore.dev>
References: <188350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188350#pullrequestreview-1087028055
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like gobject-introspection is a compile-time tool. So adding it to nativeBuildInputs makes sense.

Reviewed-by: blitz <blitz@users.noreply.github.com>
