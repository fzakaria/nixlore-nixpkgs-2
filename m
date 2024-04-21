From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latest kernel where a set of kernel modules isn't broken
Date: Sun, 21 Apr 2024 20:43:32 +0000
Message-ID: <122606.c2068192565@nixpkgs.nixlore.dev>
In-Reply-To: <122606@nixpkgs.nixlore.dev>
References: <122606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122606#issuecomment-2068192565
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not something we should have as it would require a SAT solver like a traditional package manager.

If you need OOT modules, you should use an LTS kernel anyways and do your research which one is supported by the modules you need.

If modules properly mark their supported version range, broken combinations should quickly abort eval which should make for a quick enough feedback cycle.
