From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 20:17:39 +0000
Message-ID: <185147.r1062539885@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#pullrequestreview-1062539885
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not completely against this, but wouldn't it be better to have it as a build hook instead :thinking: ?

I feel like this adds too little to be really useful, and if you need something more complex you will end up wrapping anyway, where in a build hook we could just use it as part of `stdenv.mkDerivation` instead.
