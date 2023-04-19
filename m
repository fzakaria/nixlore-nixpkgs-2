From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: comfyui
Date: Wed, 19 Apr 2023 06:38:41 +0000
Message-ID: <227006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227006
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[ComfyUI](https://github.com/comfyanonymous/ComfyUI/) is a node editor for AI models such as stable diffusion. It requires a few python packages that are not currently packaged in nixpkgs. It also would be nice to get #226998 implemented first.

See https://github.com/comfyanonymous/ComfyUI/blob/master/requirements.txt for more information.

**Metadata**

* homepage URL: https://github.com/comfyanonymous/ComfyUI
* source URL: https://github.com/comfyanonymous/ComfyUI
* license: GPL v3
* platforms: linux, *maybe* darwin or other unix systems

An example of running comfyui with ipv6 support and **without** NixOS:
```sh
python3 -m pip install -r requirements.txt
python3 main.py --listen :: --cpu # specifies to use only the CPU with pytorch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227006
