From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libclc fails with llvm 14 due to missing header from opencl
Date: Thu, 08 Dec 2022 11:28:59 +0000
Message-ID: <203526.c1342573593@nixpkgs.nixlore.dev>
In-Reply-To: <203526@nixpkgs.nixlore.dev>
References: <203526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203526#issuecomment-1342573593
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy Have you updated the libclc version as well? Both llvm and libclc originate from the same repo, so I guess that there are internal dependencies. There should probably be some mechanism to keep those package versions the same :thinking:
