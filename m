From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.makePythonWriter: fix interpreter executable
Date: Sat, 17 Jun 2023 20:57:05 +0000
Message-ID: <238317.c1595859538@nixpkgs.nixlore.dev>
In-Reply-To: <238317@nixpkgs.nixlore.dev>
References: <238317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238317#issuecomment-1595859538
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilds due to 
```diff
+ /nix/store/hj4ad4avnlmma2jcanvhhy3gk5fxyk05-replace-workspace-values.drv:{out}
      • The environments do not match:
          interpreter=''
          -/nix/store/qrygidrcibdg2yk4yiqws3320bb2xfqi-python3-3.10.12-env/bin/python
          +/nix/store/qrygidrcibdg2yk4yiqws3320bb2xfqi-python3-3.10.12-env/bin/python3.10
      ''
 ```
