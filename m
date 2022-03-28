From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Mon, 28 Mar 2022 20:54:24 +0000
Message-ID: <164132.c1081133684@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#issuecomment-1081133684
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ipfetch

Behavior is kinda weird: cat: /usr/share/ipfetch/<country>: No such file or directory
and screen clearing doesn't seem to work very well. The 'No such file or directory' seems like a packaging bug (due to Nix being 'special' in where it installs packages), the clearing screen issue I'm not sure about.
