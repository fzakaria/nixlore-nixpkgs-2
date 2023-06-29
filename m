From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 29 Jun 2023 09:33:27 +0000
Message-ID: <225513.c1612710776@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1612710776
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the CUDA libs

No, I haven't tried them. Hopefully the precompilation doesn't do any weird stuff like try to access the GPU.

I just pushed my current `patchelf` progress in case you want to try it. As mentioned above, the Qt stuff is still a work in progress but who knows, maybe CUDA will work.

EDIT: just tried it and ran into an error where it tries to debug the wrong LLVM artifact. That seems like a separate problem, let me debug...
