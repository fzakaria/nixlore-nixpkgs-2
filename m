From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn_cudatoolkit_11_0: 8.1.0 -> 8.1.1
Date: Mon, 19 Apr 2021 07:47:45 +0000
Message-ID: <119778.c822252216@nixpkgs.nixlore.dev>
In-Reply-To: <119778@nixpkgs.nixlore.dev>
References: <119778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119778#issuecomment-822252216
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But something seems to have gone wrong there with symbolic links.
> 
> I think `lsd --tree` counts the symlinks together which means the 6.6GB is definitely wrong but the 2.3GB is counted with du which is correct.

Then it is kinda expected. CUDA/CuDNN is very big. I could, however, look if we can remove the static CuDNN library, but I'll have to do some test builds.
