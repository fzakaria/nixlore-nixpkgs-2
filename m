From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Sat, 27 May 2023 00:54:32 +0000
Message-ID: <234332.c1565121119@nixpkgs.nixlore.dev>
In-Reply-To: <234332@nixpkgs.nixlore.dev>
References: <234332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234332#issuecomment-1565121119
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixxie @cstrahan  this update seems to bring a jupyterhub failure causing the downstream failures.
In this PR I've just run the nodePackages update generator.sh, It looks like related to an update of configurable-http-proxy maybe ?
Does the jupyterhub need to be updated ?
