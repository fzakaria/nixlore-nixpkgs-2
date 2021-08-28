From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Sat, 28 Aug 2021 18:47:26 +0000
Message-ID: <135488.c907671932@nixpkgs.nixlore.dev>
In-Reply-To: <135488@nixpkgs.nixlore.dev>
References: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488#issuecomment-907671932
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @yl3dy ! Dealing with overlays is kind of a pain. Is there any way we could get a feature flag on pytorch for this? I'm not familiar with the details but it seems like it could be done similar to the cuda/non-cuda situation.
