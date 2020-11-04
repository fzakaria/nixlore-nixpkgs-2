From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-{aer,aqua} tests take way too long
Date: Wed, 04 Nov 2020 16:21:50 +0000
Message-ID: <102724.c721831006@nixpkgs.nixlore.dev>
In-Reply-To: <102724@nixpkgs.nixlore.dev>
References: <102724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102724#issuecomment-721831006
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qiskit-aer build log: 
```
========== 1070 passed, 940 skipped, 98 warnings in 161.72s (0:02:41) ==========
/build/source
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/7d3pbjzxl13nprxkfpswfiipsbh4nywg-python3.8-qiskit-aer-0.6.1

Total time (nothing else running): 4m 20s
```

Qiskit-aqua build log:
```
== 1228 passed, 177 skipped, 153 deselected, 25 warnings in 188.13s (0:03:08) ==
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/yf4rpfcs5s2kjgqq6fp08kw2fy61f1aj-python3.8-qiskit-aqua-0.7.5

Total time (nothing else running): 3m 32s
```
