From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Fri, 15 Jul 2022 18:44:22 +0000
Message-ID: <169497.c1185812258@nixpkgs.nixlore.dev>
In-Reply-To: <169497@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#issuecomment-1185812258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was also able to verify that the cross builds still work by doing `nix-build -A pkgsCross.aarch64-multiplatform.protobuf3_21`
