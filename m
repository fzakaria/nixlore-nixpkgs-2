From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Wed, 05 Oct 2022 09:25:02 +0000
Message-ID: <194351.c1268180521@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1268180521
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/194111. From protobuf 3.21 on the Python major version is no longer connected. The Python version for the package is now 4.21. The `version` in the Python package thus does not match with the actual version of the Python code.

I don't think we should force version 4 of the Python bindings for 22.11.
