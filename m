From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Thu, 20 Jan 2022 20:07:37 +0000
Message-ID: <155921.c1017877389@nixpkgs.nixlore.dev>
In-Reply-To: <155921@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#issuecomment-1017877389
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During testing I noticed the resulting file needs to be sourced for completion to work in bash. Now I'm unsure how to proceed with this, should the `source ...` line be added to bashrc, if `manta` gets installed?
