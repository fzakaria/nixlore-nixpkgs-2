From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2020.3.304 -> 2021.1.1.52
Date: Tue, 23 Mar 2021 14:30:12 +0000
Message-ID: <117354.c804949905@nixpkgs.nixlore.dev>
In-Reply-To: <117354@nixpkgs.nixlore.dev>
References: <117354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117354#issuecomment-804949905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: some of the libraries have unresolved dynamic library references. We can't really solve them, since it would require patchelf-ing the libraries (which constitutes modification under the license?). However, this was also already true in the previous version. Consequently, it's up to downstream users to link these libraries.

If they are not patched then they are not usable on a nixos system. If we don't hydra cache the results the end user needs to do it anyway.
