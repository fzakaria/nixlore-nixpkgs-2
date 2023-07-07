From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Fri, 07 Jul 2023 21:14:20 +0000
Message-ID: <238630.c1626131636@nixpkgs.nixlore.dev>
In-Reply-To: <238630@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#issuecomment-1626131636
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, on x86_64-linux:

```shell
$ nix run nixpkgs#nixpkgs-review -- pr 238630
2 packages added:
python310Packages.metawear (init at 1.0.8) python311Packages.metawear (init at 1.0.8)
4 packages built:
python310Packages.metawear python310Packages.metawear.dist python311Packages.metawear python311Packages.metawear.dist
```
