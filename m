From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level kernels missing
Date: Tue, 25 Apr 2023 16:53:19 +0000
Message-ID: <228044.c1522117523@nixpkgs.nixlore.dev>
In-Reply-To: <228044@nixpkgs.nixlore.dev>
References: <228044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228044#issuecomment-1522117523
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favour of making all kernels available at the top-level for consistency, and after a bit more digging (some are aliases, some are available as `linux-…` instead of `linux_…` etc), I think the only ones missing are lxq and zen, so I'll make a PR.
