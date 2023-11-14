From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Tue, 14 Nov 2023 14:22:26 +0000
Message-ID: <207095.c1810308705@nixpkgs.nixlore.dev>
In-Reply-To: <207095@nixpkgs.nixlore.dev>
References: <207095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095#issuecomment-1810308705
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so appreciate that you provide such a detailed document about building a customized kernel.

Recently, I met some problem with building kernel with a different `stdenv`:

I can set the stdenv for the kernel itself, but I dont know how to set the `stdenv` for packages in `kernelPackages` since it's built by `linuxPackagesFor`. Would you please provide some idea to solve that?
