From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: 0.9.0.8 -> 0.9.2
Date: Tue, 16 Mar 2021 16:53:50 +0000
Message-ID: <115949.c800435171@nixpkgs.nixlore.dev>
In-Reply-To: <115949@nixpkgs.nixlore.dev>
References: <115949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115949#issuecomment-800435171
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't start when launched from command-line, see below

It's not starting because it's trying to create configuration files inside the store by default `Directory containing the configuration (default: /nix/store/70j8vq1fy711idmvc6d0cccm7zysd2zs-bazarr-0.9.2/src/data` which is read-only. It should work with the right directory.
