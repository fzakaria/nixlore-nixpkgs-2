From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.rrd: init at 2.0.3
Date: Mon, 25 Sep 2023 12:46:03 +0000
Message-ID: <257246.c1733641736@nixpkgs.nixlore.dev>
In-Reply-To: <257246@nixpkgs.nixlore.dev>
References: <257246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257246#issuecomment-1733641736
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Seems like `bulidPecl` doesn't support the `hash` attribute and strictly uses `sha256` for the `fetchurl` function it builds when there's no `src` attribute applied :wink:
