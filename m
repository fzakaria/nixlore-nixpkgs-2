From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 17:13:06 +0000
Message-ID: <180299.c1179204899@nixpkgs.nixlore.dev>
In-Reply-To: <180299@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#issuecomment-1179204899
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leapofazzam123, this was discussed previously in the resolved convos in the thread. TL;DR: it is extremely complex and difficult to build, nix doesn't have the ability to build it native on darwin right now (zig is marked broken on darwin), and the build relies on cross compilation in a way that does not lend itself to being built from source right now. Thusly @06kellyjac @sudosubin myself and other decided it was best to use the binaries for now.
