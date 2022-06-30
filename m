From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.skia-pathops: build failure on darwin (x86_64)
Date: Thu, 30 Jun 2022 09:53:53 +0000
Message-ID: <179200.c1171010354@nixpkgs.nixlore.dev>
In-Reply-To: <179200@nixpkgs.nixlore.dev>
References: <179200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179200#issuecomment-1171010354
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to this thread because visidata stopped building on Darwin. It depends on fonttools, which in turn depend on skia-pathops. The last dependency was introduced in this commit: d11da8c226563d50fd2670f2bd5921705fd746b4
