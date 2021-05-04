From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Tue, 04 May 2021 17:30:18 +0000
Message-ID: <121606.c832115326@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-832115326
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo it is definitely supported upstream (see e.g. aarch64 wheels on https://pypi.org/project/qiskit-terra/#files), so I'm confused by these build errors.

I'm leaning in favor of just disabling these tests, b/c the build for ``qiskit-terra`` is passing on hydra for aarch64 (well, it was until something broke it last night?).
Thoughts?

How can I get your bot to re-run aarch64 tests? I just pushed updates that should fix this.
@GrahamcOfBorg build python38Packages.qiskit
