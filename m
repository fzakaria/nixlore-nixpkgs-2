From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Tue, 26 Apr 2022 20:19:25 +0000
Message-ID: <167195.c1110211175@nixpkgs.nixlore.dev>
In-Reply-To: <167195@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#issuecomment-1110211175
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lsquic requires a specific version of boringssl, see <https://github.com/litespeedtech/lsquic#Requirements>.

I am not sure if this is really necessary and no newer boringssl version can be used, but I cannot judge that.
