From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 02 Oct 2023 07:49:41 +0000
Message-ID: <255998.c1742549875@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1742549875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After all, we might want to stick with 2.13.0 for now.
Indeed, while trying to update `tensorflow-bin` from 2.13.0 to 2.14.0, I faced a dependency issue.
`ml-dtypes` had to be pinned to 0.2.0 by TF developpers as some type has been deprecated in 0.3.0+.
See: https://github.com/NixOS/nixpkgs/pull/258546#issuecomment-1742544230
