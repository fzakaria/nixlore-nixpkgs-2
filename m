From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Thu, 02 Sep 2021 15:22:00 +0000
Message-ID: <127249.c911802346@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-911802346
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @r-burns thanks for this info, makes sense :facepalm: . I wonder if theres an easy enough way to treat the `buildInputs` as more important by setting them earlier in the path than stdenv.mkDerivation :thinking: ?
