From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.tinycc-musl: init at 0.9.27
Date: Mon, 18 Sep 2023 17:40:16 +0000
Message-ID: <255797.c1724074047@nixpkgs.nixlore.dev>
In-Reply-To: <255797@nixpkgs.nixlore.dev>
References: <255797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255797#issuecomment-1724074047
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular this is not taking advantage of the compiler vs libs split, instead doing some ad-hoc boostrapping within the package. We should distinguish tcc using musl from tcc built with musl, and then the compiler vs libs split will help here not feel like an extra hoop to jump through.
