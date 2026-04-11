From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuntimeError: PyTorch is not linked with support for X devices
Date: Sat, 11 Apr 2026 19:57:38 +0000
Message-ID: <192596.c4230085868@nixpkgs.nixlore.dev>
In-Reply-To: <192596@nixpkgs.nixlore.dev>
References: <192596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192596#issuecomment-4230085868
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch with ROCm is actively maintained so closing this as the main request should be satisfied.

While torch does have a USE_OPENCL flag, it's not in a usable state so there's not any actionable work on our side unless upstream improve it. https://github.com/pytorch/pytorch/issues/87350
