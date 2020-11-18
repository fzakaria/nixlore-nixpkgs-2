From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kenlm: init at unstable-2020-11-14
Date: Wed, 18 Nov 2020 14:56:25 +0000
Message-ID: <103858.r533525779@nixpkgs.nixlore.dev>
In-Reply-To: <103858@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858#pullrequestreview-533525779
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed review! (If you can't tell, I don't write a lot of Nix and cargo-culted much of this commit).

I've resolved all of your comments; in general, I did exactly as requested, except that I removed the "doCheck" entirely (there's no obvious test target in `kenlm`).
