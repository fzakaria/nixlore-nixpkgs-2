From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default golang to 1.19
Date: Thu, 22 Sep 2022 00:18:14 +0000
Message-ID: <192333.c1254357836@nixpkgs.nixlore.dev>
In-Reply-To: <192333@nixpkgs.nixlore.dev>
References: <192333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192333#issuecomment-1254357836
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides fixing or pinning broken builds/nixosTests would need to check vendor hashes are reproducible or fix/pin them as well. 

The PR for 1.18 has more detail about what needs to be done when changing the default `go`: https://github.com/NixOS/nixpkgs/pull/179622
