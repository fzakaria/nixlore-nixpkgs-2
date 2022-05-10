From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: drop kernel modules package
Date: Tue, 10 May 2022 19:31:38 +0000
Message-ID: <172374.c1122783116@nixpkgs.nixlore.dev>
In-Reply-To: <172374@nixpkgs.nixlore.dev>
References: <172374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172374#issuecomment-1122783116
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR that enables the kernel configs for Anbox limits the kernel to "5.0+" so we should probably do the same in the module by changing the assertion line to reflect the relevant breakage
