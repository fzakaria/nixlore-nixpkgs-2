From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA-Team: discuss binary distribution via Hydra or otherwise
Date: Tue, 02 Jan 2024 11:48:39 +0000
Message-ID: <232440.c1873929223@nixpkgs.nixlore.dev>
In-Reply-To: <232440@nixpkgs.nixlore.dev>
References: <232440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232440#issuecomment-1873929223
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing to note is that technically there's no reason not to cache the redist FODs, other than that it'd be weird to expose them in separate attributes just for hydra. They're explicitly redistributable and we don't patch their contents. Related: https://github.com/NixOS/nixpkgs/issues/106471
