From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Mon, 04 Sep 2023 14:21:51 +0000
Message-ID: <161431.c1705354867@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1705354867
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we could solve this directly in the wrapper without having to patch the source. I don't have an nvidia GPU anymore and rarely use non-NixOS guests, so if someone else wants to work on it please feel free. 

Here was my previous attempt on my now slowly bitrotting repo: https://github.com/adamcstephens/lxd-nixos/pull/2/files (Don't use this repo, most of this work has moved or is moving directly into nixpkgs)
