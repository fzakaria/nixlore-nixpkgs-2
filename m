From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuntimeError: PyTorch is not linked with support for X devices
Date: Tue, 24 Jan 2023 04:23:31 +0000
Message-ID: <192596.c1401379037@nixpkgs.nixlore.dev>
In-Reply-To: <192596@nixpkgs.nixlore.dev>
References: <192596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192596#issuecomment-1401379037
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We added ROCm support to torch in e539c148f39d7450c6ac701f0ec3404568764859.
I'm not sure how OpenCL support is going to go, but if you use an AMD GPU you should be set for now.
