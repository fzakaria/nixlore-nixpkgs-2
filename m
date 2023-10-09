From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: fix cross-compilation
Date: Mon, 09 Oct 2023 21:56:40 +0000
Message-ID: <259941.c1753937269@nixpkgs.nixlore.dev>
In-Reply-To: <259941@nixpkgs.nixlore.dev>
References: <259941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259941#issuecomment-1753937269
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure has https://github.com/blueman-project/blueman/blob/099a543fcb78cca2f5a104139be4f87270002249/configure.ac#L44-L46 `disable-runtime-deps-check`

Switched to using that and updated the commit msg
