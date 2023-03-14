From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Tue, 14 Mar 2023 07:06:06 +0000
Message-ID: <220586.c1467491611@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1467491611
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not super comfortable with asserts in the derivation because (afaik) they can't be overridden. Thoughts on me updating meta.broken to ensure either both are compiled with CUDA, or neither are?

I understand it's a compromise. IIRC if we set `meta.broken` here, we'll just exclude the broken package from ofborg and nixpkgs-review, contrary to the purpose.
