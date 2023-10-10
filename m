From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Tue, 10 Oct 2023 20:51:35 +0000
Message-ID: <251465.c1756227020@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1756227020
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested nixpgs-review on aarch64-darwin and it builds fine. vcpkg list seems to want to write to the nix store tho:

`[nix-shell:~/.cache/nixpkgs-review/pr-251465]$ vcpkg list
create_directories("/nix/store/0nj7wqcs97i4kchw9h8qfh609kwfzzbl-vcpkg-2023.08.09/share/vcpkg/installed"): Permission denied
`
