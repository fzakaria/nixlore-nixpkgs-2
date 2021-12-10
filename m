From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 10 Dec 2021 13:10:54 +0000
Message-ID: <124556.c990961550@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-990961550
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other discussion seemed resolved because this addition is not a performance _regression_ and the trade-off can be adjusted later.

It's just that the sanitizing seems to break the build on Darwin as well, besides the `stdenv.cc` issue, as mentioned in @bergkvist comment: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766237818 .

What do you think @tfc ?
