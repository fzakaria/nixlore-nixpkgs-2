From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udevRules: missing documentation
Date: Sat, 05 Nov 2022 13:22:55 +0000
Message-ID: <199671.c1304546153@nixpkgs.nixlore.dev>
In-Reply-To: <199671@nixpkgs.nixlore.dev>
References: <199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199671#issuecomment-1304546153
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost everything passed to stdenv.mkDerivation gets exposed as environment variables in the builder processes, so `udevRules` isn't anything special to mkDerivation.
