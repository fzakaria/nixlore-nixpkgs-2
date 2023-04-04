From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Tue, 04 Apr 2023 16:41:21 +0000
Message-ID: <224646.c1496285390@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1496285390
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela actually, I don't know for sure if https://github.com/NixOS/nixpkgs/pull/178440 is the cause, I only assumed so because this error appeared in the torch 2.0 PR only after I rebased on master. Maybe I prematurely jumped to conclusions. As for `backendStdenv`, it's being removed by https://github.com/NixOS/nixpkgs/pull/223664
