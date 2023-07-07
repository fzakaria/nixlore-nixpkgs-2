From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Fri, 07 Jul 2023 08:27:34 +0000
Message-ID: <241539.c1625027676@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1625027676
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue I linked seems to indicate this issue can happen when the temporary directory that nix uses for builds is `noexec`. What does the mount of `/tmp` look like?
