From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Mon, 12 Jul 2021 10:30:47 +0000
Message-ID: <89929.c878164833@nixpkgs.nixlore.dev>
In-Reply-To: <89929@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#issuecomment-878164833
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed TODOs, hardcoded path to build-time $CC / $CXX in compile script remain. (Maybe adding the stdenv's compiler & fixing the paths to the runtime-correct one would be the best way? I'm open for suggestions.)
- Fixed Cairo on Darwin with a workaround, filed & linked upstream bug https://github.com/fltk/fltk/issues/250.
- Fixed afterstep on non-NixOS Linux.
- Fixed docs generation.

Fingers crossed that I didn't miss anything? :crossed_fingers:
