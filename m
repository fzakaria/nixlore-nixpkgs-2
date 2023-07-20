From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Thu, 20 Jul 2023 02:56:23 +0000
Message-ID: <243372.c1643030371@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1643030371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant lines from `NIXOS_OZONE_WL=1 vscode --verbose`
`[347618:0719/215414.133193:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[347618:0719/215414.134162:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[347632:0719/215414.151686:ERROR:egl_util.cc(44)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[347632:0719/215414.152695:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization`
