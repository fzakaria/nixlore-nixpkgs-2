From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL not working in Proton
Date: Mon, 11 Jul 2022 12:09:48 +0000
Message-ID: <148483.c1180331396@nixpkgs.nixlore.dev>
In-Reply-To: <148483@nixpkgs.nixlore.dev>
References: <148483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148483#issuecomment-1180331396
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know why it can't reach these libs...
```
❯❯❯❯ steam                                                                                                          
steam.sh[180052]: Running Steam on nixos 22.11 64-bit                                                               
steam.sh[180052]: STEAM_RUNTIME is enabled automatically                                                            
setup.sh[180135]: Steam runtime environment up-to-date!                                                             
run.sh[180147]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[180052]: Steam client's requirements are satisfied                                                         
```
`run.sh` must be patched.
