From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.{jax,jaxlib,jaxlib-bin}: 0.4.17 -> 0.4.18
Date: Fri, 13 Oct 2023 06:33:31 +0000
Message-ID: <259744.c1760978415@nixpkgs.nixlore.dev>
In-Reply-To: <259744@nixpkgs.nixlore.dev>
References: <259744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259744#issuecomment-1760978415
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff, it appears that only jaxlib-bin could potentially have switched to using CUDA 12 related stuff. `cudaPackages` has not been changed anywhere... Which jaxlib version are you using?
