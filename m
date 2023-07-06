From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Thu, 06 Jul 2023 08:50:04 +0000
Message-ID: <241539.c1623244947@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1623244947
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore the pkgsi686Linux package set is explicitly meant for compiling 32-bit executables on 64-bit linux so I suspect your issue is something else.

FYI I've tried compiling multiple versions of the `pkgsi686Linux.nvidia-vaapi-driver` package specifically `0.0.5`, `0.0.8`, `0.0.9` and `0.0.10` which all fail with the same error as posted above.
