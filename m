From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two CoreFoundations lead to redefinition errors
Date: Mon, 12 Sep 2022 17:36:50 +0000
Message-ID: <189687.c1244075900@nixpkgs.nixlore.dev>
In-Reply-To: <189687@nixpkgs.nixlore.dev>
References: <189687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189687#issuecomment-1244075900
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered a problem with this approach. Building the frameworks depends on MacOSX-SDK, which transitively depends on fetching patches using curl, but curl needs CoreFoundation to build.
