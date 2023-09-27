From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Wed, 27 Sep 2023 21:53:55 +0000
Message-ID: <244742.c1738128820@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1738128820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> option B).

boils down to running ``rm -rf ~/.config/*/{Default/GPUCache,GrShaderCache,ShaderCache}`` and for simplicity just delete it for everything chromium based.
