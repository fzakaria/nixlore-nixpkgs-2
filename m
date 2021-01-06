From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: unbreak the build
Date: Wed, 06 Jan 2021 19:40:21 +0000
Message-ID: <108595.c755578511@nixpkgs.nixlore.dev>
In-Reply-To: <108595@nixpkgs.nixlore.dev>
References: <108595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108595#issuecomment-755578511
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed packages are due to python2.7-cffi failing to build. Looking at the patch, it should not break anything that is not yet broken.
