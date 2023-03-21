From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Tue, 21 Mar 2023 20:17:31 +0000
Message-ID: <222220.c1478526972@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1478526972
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that debug frames sections are emitted on aarch64-darwin, it seems like a upstream bug to not skip the test on this platform.
They do it for Windows on x64 or arm64, I believe.
