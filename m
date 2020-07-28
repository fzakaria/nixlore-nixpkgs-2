From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix CMAKE_FIND_FRAMEWORK
Date: Tue, 28 Jul 2020 21:54:01 +0000
Message-ID: <94090.c665303070@nixpkgs.nixlore.dev>
In-Reply-To: <94090@nixpkgs.nixlore.dev>
References: <94090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94090#issuecomment-665303070
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course. What I was wondering is why this flag is not specific to darwin ? Like 
``` if stdenv.platform == "darwin" then // include the flag.```.

Found the answer by myself :-). Because it is a bash script, not a nix file.
