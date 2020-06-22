From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling ruby pulls in host package despite it being in nativeBuildInputs
Date: Mon, 22 Jun 2020 07:45:27 +0000
Message-ID: <91265.c647346535@nixpkgs.nixlore.dev>
In-Reply-To: <91265@nixpkgs.nixlore.dev>
References: <91265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91265#issuecomment-647346535
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you use `callPackage`, the splicing automatically passes it the correct version (`buildPackages` or not). However, if you pass in something explicitly, you need to choose. Have a look at https://github.com/NixOS/nixpkgs/issues/68967#issuecomment-532432617.
