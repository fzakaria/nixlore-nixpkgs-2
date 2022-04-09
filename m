From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] resholve: 0.6.9 -> 0.8.0 + API reorganization
Date: Sat, 09 Apr 2022 04:46:45 +0000
Message-ID: <167905.c1093685995@nixpkgs.nixlore.dev>
In-Reply-To: <167905@nixpkgs.nixlore.dev>
References: <167905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167905#issuecomment-1093685995
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @cole-h @clkamp @toonn @kwbauson @ninlives @utdemir I think you all have some uses of resholve; just a heads-up that when this PR is available in nixpkgs you'll need some renames:
  - `resholvePackage` -> `resholve.mkDerivation`
  - `resholveScript` -> `resholve.writeScript`
  - `resholveScriptBin` -> `resholve.writeScriptBin`
