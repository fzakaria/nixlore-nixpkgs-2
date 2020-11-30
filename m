From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.nibabel: 3.2.0 -> 3.2.1
Date: Mon, 30 Nov 2020 16:38:27 +0000
Message-ID: <105424.c735899536@nixpkgs.nixlore.dev>
In-Reply-To: <105424@nixpkgs.nixlore.dev>
References: <105424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105424#issuecomment-735899536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashgillman

python37Packages.nitime:

```                                                                                                                                                                                         Current thread 0x000000010af6ddc0 (most recent call first):                                                                                                                                   File "/nix/store/5b6vz9qvgq0cg7s6y2dzkh5wgxyx2gmf-python3.7-matplotlib-3.3.2/lib/python3.7/site-packages/matplotlib/backend_bases.py", line 3499 in new_figure_manager_given_figure         File "/nix/store/5b6vz9qvgq0cg7s6y2dzkh5wgxyx2gmf-python3.7-matplotlib-3.3.2/lib/python3.7/site-packages/matplotlib/backend_bases.py", line 3494 in new_figure_manager
  File "/nix/store/5b6vz9qvgq0cg7s6y2dzkh5wgxyx2gmf-python3.7-matplotlib-3.3.2/lib/python3.7/site-packages/matplotlib/pyplot.py", line 315 in new_figure_manager
  File "/nix/store/5b6vz9qvgq0cg7s6y2dzkh5wgxyx2gmf-python3.7-matplotlib-3.3.2/lib/python3.7/site-packages/matplotlib/pyplot.py", line 693 in figure
  File "/private/tmp/nix-build-python3.7-nitime-0.8.1.drv-0/nitime-0.8.1/nitime/viz.py", line 255 in drawmatrix_channels
```
