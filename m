From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: init julia_10-bin and julia_16-bin
Date: Mon, 17 May 2021 08:48:02 +0000
Message-ID: <123188.c842143454@nixpkgs.nixlore.dev>
In-Reply-To: <123188@nixpkgs.nixlore.dev>
References: <123188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123188#issuecomment-842143454
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick stab at getting this running on x86_64-darwin, but the test suite isn't happy: https://gist.github.com/samuela/257b66127bceffcc11453a6992a92d3d. It's something having to do with spawning the test threads, potentially related to the `net_on` adventures...
