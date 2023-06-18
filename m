From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Sun, 18 Jun 2023 23:44:14 +0000
Message-ID: <158947.c1596308668@nixpkgs.nixlore.dev>
In-Reply-To: <158947@nixpkgs.nixlore.dev>
References: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1596308668
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround (tested for vscode) is to avoid using the GPU, by either enabling SwiftShader with `--use-gl=angle --use-angle=swiftshader`, or disabling hardware acceleration with `--disable-gpu`.
