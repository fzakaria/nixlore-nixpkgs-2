From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.0.12 -> 0.1.0
Date: Mon, 16 May 2022 21:53:18 +0000
Message-ID: <173029.c1128174306@nixpkgs.nixlore.dev>
In-Reply-To: <173029@nixpkgs.nixlore.dev>
References: <173029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173029#issuecomment-1128174306
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that they changed from automatically chosen wgpu backends to OpenGL and the derivation does not add any GL libs anywhere. Adding libglvnd to LD_LIBRARY_PATH should work around this.
