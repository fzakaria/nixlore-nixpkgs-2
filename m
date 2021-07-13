From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Move makeWrapper to nativeBuildInputs for some packages
Date: Tue, 13 Jul 2021 15:40:54 +0000
Message-ID: <130044.r705355220@nixpkgs.nixlore.dev>
In-Reply-To: <130044@nixpkgs.nixlore.dev>
References: <130044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130044#pullrequestreview-705355220
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only firefox hasn't been built, but its usage of makeWrapper seems normal.

Looking forward to `strictDeps`, which will break `buildInputs = [ makeWrapper ]`, giving clarity as to what these mkDerivation attributes are.

Reviewed-by: roberth <roberth@users.noreply.github.com>
