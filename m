From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Thu, 16 Mar 2023 14:38:58 +0000
Message-ID: <220341.c1472106771@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1472106771
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a brief ~~disillusionment session~~ [chat](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$psIEnYUSaXd6fv9hteHFDXTSKslNapq-Z9gcj9QHO94?via=nixos.org&via=matrix.org&via=nixos.dev) with nixpgks' gurus, I think we should rebuild scipy with the same nvcc-compatible `stdenv`. This would probably require https://github.com/NixOS/nixpkgs/pull/173411 again
