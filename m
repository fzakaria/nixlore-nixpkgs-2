From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 27 Apr 2022 15:52:48 +0000
Message-ID: <158486.c1111168973@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1111168973
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By saying the plain-built singularity, I means by building and running one of the singularity packages provided by this PR, without the NixOS module.


https://gist.github.com/SomeoneSerge/21a78dcf2a2178e585c3e448fa1f6183

TLDR: it works (with userns, I guess), but has no means to know to use `/run/opengl-driver/lib`
