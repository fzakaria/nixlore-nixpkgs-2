From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: drop kernel modules package
Date: Tue, 10 May 2022 19:33:02 +0000
Message-ID: <172374.r968310865@nixpkgs.nixlore.dev>
In-Reply-To: <172374@nixpkgs.nixlore.dev>
References: <172374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172374#pullrequestreview-968310865
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Newer kernels (5.0 upwards) actually include these modules, so the external kmod isn't necessary anymore. 

If they're broken on older kernels anyways, might as well drop the package. It won't be needed in the future either.
