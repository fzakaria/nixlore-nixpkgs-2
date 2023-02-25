From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/documentation -> Fix issue #192479
Date: Sat, 25 Feb 2023 17:47:32 +0000
Message-ID: <192491.c1445168098@nixpkgs.nixlore.dev>
In-Reply-To: <192491@nixpkgs.nixlore.dev>
References: <192491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192491#issuecomment-1445168098
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixing a rendering error in third-party renderers by patching it here doesn't seem like a good idea to be honest. removing the `$` may also mess with rendering these blocks *properly* (including making the `$` unselectable) once that gets hooked up.
