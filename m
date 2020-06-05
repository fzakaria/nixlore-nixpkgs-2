From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Typora package (link) broken.
Date: Fri, 05 Jun 2020 21:23:50 +0000
Message-ID: <89482.c639827693@nixpkgs.nixlore.dev>
In-Reply-To: <89482@nixpkgs.nixlore.dev>
References: <89482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89482#issuecomment-639827693
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version referenced is simply outdated and not available any more from upstream. Switching to the `tar.gz` is no solution, as the contents may change without being visible through the file name, leading to a hash mismatch and breaking the build.
