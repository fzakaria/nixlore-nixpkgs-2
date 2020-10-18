From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linuxPackages.nvidia_x11.persistenced: fix build"
Date: Sun, 18 Oct 2020 18:47:26 +0000
Message-ID: <101017.c711370661@nixpkgs.nixlore.dev>
In-Reply-To: <101017@nixpkgs.nixlore.dev>
References: <101017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101017#issuecomment-711370661
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to rebuild without `nvidiaPersistenced = true;` and it fails to build if included.
