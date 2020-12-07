From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-scripts is broken in master
Date: Mon, 07 Dec 2020 14:43:44 +0000
Message-ID: <106253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106253
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nix-prefetch-scripts` package no longer compiles in `master` because its dependency `python3.8-breezy` is broken:

~~~
/build/breezy-3.1.0/dist /build/breezy-3.1.0                                                                                                                                                                       
Processing ./breezy-3.1.0-cp38-cp38-linux_x86_64.whl                                                                                                                                                               
Requirement already satisfied: dulwich>=0.19.12 in /nix/store/sag6l40qp5x27zr6m3spkswc1h2zlbwp-python3.8-dulwich-0.20.14/lib/python3.8/site-packages (from breezy==3.1.0) (0.20.14)                                
ERROR: Could not find a version that satisfies the requirement patiencediff (from breezy)                                                                                                                          
ERROR: No matching distribution found for patiencediff                                                                                                                                                             
builder for '/nix/store/3wf38d1nidny3ds20cgb8ra3d7mjxc5d-python3.8-breezy-3.1.0.drv' failed with exit code 1       
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106253
