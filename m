From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] vtk_9: Try to use external dependencies
Date: Fri, 22 Nov 2024 01:17:14 +0000
Message-ID: <171934.c2492676187@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934#issuecomment-2492676187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the vendored libraries causing trouble with new compilers again. Do you think it might be easier to devendor these piece‐by‐piece rather than all at once, or are there reasons that wouldn’t be possible? I noticed that the `VTK_MODULE_USE_EXTERNAL_*` options don’t always seem to work.
