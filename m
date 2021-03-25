From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed build when installing Nix package manager from source
Date: Thu, 25 Mar 2021 18:51:05 +0000
Message-ID: <117389.c807276658@nixpkgs.nixlore.dev>
In-Reply-To: <117389@nixpkgs.nixlore.dev>
References: <117389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117389#issuecomment-807276658
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmward 
Script is a bit outdated, indeed, but I'm still glad you could make use of it. Your changes look really great, I'd like to incorporate them into my distribution if you don't mind.

Regarding the linking with seccomp, I think you have two options: add an override `withLibseccomp = false;` to the nixpkgs/config.nix, or (what I do) is to have `filter-syscalls = false` in your nix.conf.
