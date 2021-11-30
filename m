From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix build of all camlibs
Date: Tue, 30 Nov 2021 00:08:59 +0000
Message-ID: <147827.c982147801@nixpkgs.nixlore.dev>
In-Reply-To: <147827@nixpkgs.nixlore.dev>
References: <147827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147827#issuecomment-982147801
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good!  Could you please add `pkg-config` to `nativeBuildInputs`, so that these new dependencies will be picked up when cross compiling?  Thanks!
