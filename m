From: "vrmiguel" <vrmiguel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Tue, 07 Feb 2023 20:02:12 +0000
Message-ID: <213983.c1421367568@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1421367568
X-GitHub-Login: vrmiguel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was having the same issue today on NixOS 23.05 w/ `amdgpu`

Setting `hardware.opengl.driSupport32Bit = true` seems to fix the problem
