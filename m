From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip vrf exec fails with BPF error
Date: Tue, 25 Jan 2022 14:13:13 +0000
Message-ID: <145673.c1021222861@nixpkgs.nixlore.dev>
In-Reply-To: <145673@nixpkgs.nixlore.dev>
References: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673#issuecomment-1021222861
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway Failed to load BPF prog: 'Operation not permitted' not about memory. This is about permittions and BPF.

It actually is, please read the kernel thread I linked above if you'd like to know more.

However, I don't think we can really fix something for you considering that you don't seem to be using Nix/NixOS and this is the issue tracker for these projects.
