From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: unstable-2021-05-04 -> unstable-2022-03-19
Date: Thu, 18 Aug 2022 18:45:03 +0000
Message-ID: <187322.c1219818576@nixpkgs.nixlore.dev>
In-Reply-To: <187322@nixpkgs.nixlore.dev>
References: <187322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187322#issuecomment-1219818576
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the notation:

`broken = kernel.kernelAtLeast "5.15" || kernel.isHardened;`

Is it what you had in mind?
