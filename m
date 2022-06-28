From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.matrix-common: 1.1.0 -> 1.2.1
Date: Tue, 28 Jun 2022 06:38:56 +0000
Message-ID: <176836.r1021183791@nixpkgs.nixlore.dev>
In-Reply-To: <176836@nixpkgs.nixlore.dev>
References: <176836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176836#pullrequestreview-1021183791
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regressions:
```
error: builder for '/nix/store/21clr05a1xyqf9vk62bljsihqg1h8kiy-matrix-synapse-1.61.0.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: canonicaljson>=1.4.0 in /nix/store/izvxvlcggbp0za79kx79nzlhn22ddjmd-python3.10-canonicaljson-1.6.2/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (1.6.2)
       > Requirement already satisfied: typing-extensions>=3.10.0.1 in /nix/store/h54bi2dk34nv8r66qjzygdq2ax450rm7-python3.10-typing-extensions-4.1.1/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (4.1.1)
       > Requirement already satisfied: ijson>=3.1.4 in /nix/store/56jd7yc31ap2zrvjy6i7v95hpxci42vc-python3.10-ijson-3.1.4/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (3.1.4)
       > Requirement already satisfied: pymacaroons>=0.13.0 in /nix/store/bzi7a08g3nacwmj01njf4zb1rb6hbqsx-python3.10-pymacaroons-0.13.0/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (0.13.0)
       > Requirement already satisfied: bleach>=1.4.3 in /nix/store/7basr819la1gm5gmas4i5r4mrdlg4y19-python3.10-bleach-5.0.0/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (5.0.0)
       > Requirement already satisfied: bcrypt>=3.1.0 in /nix/store/69gi4r0vjx0fl408sn9y0c55s8xrgrsg-python3.10-bcrypt-3.2.0/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (3.2.0)
       > Requirement already satisfied: cryptography>=3.4.7 in /nix/store/vfy5zgalsjcrvsg2prjdqq85klq2iv7b-python3.10-cryptography-37.0.2/lib/python3.10/site-packages (from matrix-synapse==1.61.0) (37.0.2)
       > ERROR: Could not find a version that satisfies the requirement matrix-common<1.2.0,>=1.1.0 (from matrix-synapse) (from versions: none)
       > ERROR: No matching distribution found for matrix-common<1.2.0,>=1.1.0
       >
```
