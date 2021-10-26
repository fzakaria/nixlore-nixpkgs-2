From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: error: Ada compiler not installed on this system
Date: Tue, 26 Oct 2021 11:44:38 +0000
Message-ID: <142943.c951852188@nixpkgs.nixlore.dev>
In-Reply-To: <142943@nixpkgs.nixlore.dev>
References: <142943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142943#issuecomment-951852188
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell -p gnat` does not work well because it also pulls in the regular stdenv with the regular gcc without ada support

aah! problem solved (at least we have a workaround)
