From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: add support for virgl_renderer{,_next}
Date: Sat, 16 Jul 2022 08:31:11 +0000
Message-ID: <165128.c1186119774@nixpkgs.nixlore.dev>
In-Reply-To: <165128@nixpkgs.nixlore.dev>
References: <165128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165128#issuecomment-1186119774
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out we can just use the system virglrenderer, and avoid all the complexity and hacks.  I wasn't sure this would work, because it won't be linked against minigbm, but it works fine in my testing with cross-domain virtio-gpu.
