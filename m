From: "c0sco" <c0sco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Sat, 04 May 2024 02:06:55 +0000
Message-ID: <195117.c2093958232@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-2093958232
X-GitHub-Login: c0sco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm also hitting the same issue when attempting to package a Rust-based tool that has an ssh://git@github.com URL in its Cargo.lock. Switch to https seems to have solved this for me for now.
