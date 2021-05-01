From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neofetch: set meta.mainProgram
Date: Sat, 01 May 2021 20:16:49 +0000
Message-ID: <121430.c830688497@nixpkgs.nixlore.dev>
In-Reply-To: <121430@nixpkgs.nixlore.dev>
References: <121430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121430#issuecomment-830688497
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `unstable-` is actually part of the version, but still taken into account for the executable name. While this is fine to merge, this actually seems like a bug in Nix to me.
