From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Sat, 29 Apr 2023 18:21:14 +0000
Message-ID: <93489.c1528844486@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-1528844486
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting back @dukc . From my understanding the issue was a mismatch between mesa in upstream (nixpkg) versus compositor's version.

Regarding wrong primary display adapter, I wasn't able to solve it either.

Since you mentioned it, I removed my NVIDIA GPU and I can confirm that amdgpu/mesa driver is prone to hard crashing with DX12 games over Proton 8/7 :/
