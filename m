From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-appindicator: Make multi output
Date: Sat, 27 Feb 2021 10:16:20 +0000
Message-ID: <114483.c787049363@nixpkgs.nixlore.dev>
In-Reply-To: <114483@nixpkgs.nixlore.dev>
References: <114483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114483#issuecomment-787049363
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some data points:
- The `gtk3` closure size:
`/nix/store/nb9dx0v21kmp6xhhjqwsdd1gw11my7pq-gtk+3-3.24.24        302.4M`

- The `gtk3.dev` closure size:
`/nix/store/s8n7s3x5r3nzfgj8lzcxrl1zvryy2xrz-gtk+3-3.24.24-dev    930.5M`

And as for the `libayatana-appindicator` closure sizes:

- Before this PR:
`/nix/store/05k80dpnfgz73awks4nrvgl64396dxpi-libayatana-appindicator-gtk3-0.5.5   931.9M`

- After this PR
`/nix/store/9h6rila84iz7z22i51ip18m3dki3h0fx-libayatana-appindicator-gtk3-0.5.5   303.8M`

I think this goes to show that propagating inputs is clearly not an acceptable solution.

-----
cc @worldofpeace
