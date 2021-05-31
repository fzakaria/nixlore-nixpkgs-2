From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Mon, 31 May 2021 14:44:57 +0000
Message-ID: <125070.c851536986@nixpkgs.nixlore.dev>
In-Reply-To: <125070@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#issuecomment-851536986
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a datapoint I get:
```
sudo results/nvfancontrol/bin/nvfancontrol 
[sudo] password for teto: 
WARN - No config file found; using default curve
INFO - NVIDIA driver version: 460.73.01
INFO - NVIDIA graphics adapter #0: GeForce GTX 970
INFO -   GPU #0 coolers: COOLER-0
ERROR - Could not update fan speed: XNVCtrl QueryAttr(COOLER_MANUAL_CONTROL) failed; error 0
ERROR - Could not update fan speed: XNVCtrl QueryAttr(COOLER_MANUAL_CONTROL) failed; error 0
```
