From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Wed, 10 Feb 2021 18:44:49 +0000
Message-ID: <110365.c776928019@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-776928019
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I swiched to @tadeokondrak’s approach, wrapped `vspipe` and added the needed makeWrapper options to mpv.

Also, to make `propagatedBuildInputs` work, I added a function that recursively gets the `propagatedBuildInputs` of all plugins and added the python environment as path to the environment. I’m not sure if this is the best way to do it.
