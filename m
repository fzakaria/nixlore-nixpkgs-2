From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Sun, 31 Jul 2022 00:29:21 +0000
Message-ID: <113317.c1200319987@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-1200319987
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the tests works for me as well:
```
nix-build -A postrunner.tests
this derivation will be built:
/nix/store/wcy1bz1bz8xq9cgbz3x9krm95cz26zqi-postrunner-1.0.5-tests.drv
building '/nix/store/wcy1bz1bz8xq9cgbz3x9krm95cz26zqi-postrunner-1.0.5-tests.drv'...
Usage postrunner <command> [options]
All test for postrunner-1.0.5-tests passed
/nix/store/9iasxdx9pv75ki2jcdly833xjmarn90v-postrunner-1.0.5-tests
```
I have nix (Nix) 2.8.1
