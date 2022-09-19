From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [22.05] cosign: 1.8.0 -> 1.12.0
Date: Mon, 19 Sep 2022 13:02:43 +0000
Message-ID: <191885.c1250990624@nixpkgs.nixlore.dev>
In-Reply-To: <191885@nixpkgs.nixlore.dev>
References: <191885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191885#issuecomment-1250990624
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go 1.18 works on x86 darwin upstream because it uses the `darwin.apple_sdk_11_0.callPackage` trick, which isn't available on 22.05.
