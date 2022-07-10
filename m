From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] go_1_18: Use apple_sdk_11_0.callPackage
Date: Sun, 10 Jul 2022 14:04:16 +0000
Message-ID: <180704.c1179735236@nixpkgs.nixlore.dev>
In-Reply-To: <180704@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704#issuecomment-1179735236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the Go-using packages that are marked broken on x86_64-darwin also have that removed in this PR?

Please lets do this in another PR. I don't want the go 1.18 PR to completely grow out of hand. There might also be failing tests or go.sum/vendoring files which need updating.
