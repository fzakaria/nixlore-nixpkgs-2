From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: add missing mkdir to caCertificates derivation
Date: Tue, 20 Sep 2022 11:34:51 +0000
Message-ID: <191988.c1252223617@nixpkgs.nixlore.dev>
In-Reply-To: <191988@nixpkgs.nixlore.dev>
References: <191988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191988#issuecomment-1252223617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing a fix!

> any hints as to how to improve testing

I don't see an efficient way to test the actual functionality, but we could ensure that it builds by adding it to one of the examples in `pkgs/build-support/docker/examples.nix`. Add a comment like `# ensure that caCertificaties builds` so that it doesn't get removed by accident later.
