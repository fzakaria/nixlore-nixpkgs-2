From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urllib3 broken in darwin-aarch64
Date: Sat, 25 Jun 2022 20:36:04 +0000
Message-ID: <178954.c1166357664@nixpkgs.nixlore.dev>
In-Reply-To: <178954@nixpkgs.nixlore.dev>
References: <178954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178954#issuecomment-1166357664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> urllib3 broken in darwin-aarch64

urllib3 is not broken on m1 macs but one of its dependencies, pyopenssl, has no upstream support for m1 macs. See https://github.com/pyca/pyopenssl/issues/873

and dupe of #175875
