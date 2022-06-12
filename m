From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package wg-add.sh script
Date: Sun, 12 Jun 2022 08:21:58 +0000
Message-ID: <116679.c1153100406@nixpkgs.nixlore.dev>
In-Reply-To: <116679@nixpkgs.nixlore.dev>
References: <116679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116679#issuecomment-1153100406
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of k3s 1.23.6 (updated to [here](https://github.com/NixOS/nixpkgs/pull/171999)), wireguard can be used with the `--flannel-backend=wireguard-native` flag. This doesn't use the `wg-add.sh` script, and I've verified the nixpkgs k3s package functions correctly with that backend.

Closing this issue as fixed by using the native backend instead; please do drop a word if you run into any issues there!
