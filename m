From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Thu, 13 Apr 2023 16:11:28 +0000
Message-ID: <225058.c1507233810@nixpkgs.nixlore.dev>
In-Reply-To: <225058@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#issuecomment-1507233810
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI there is [flake.nix](https://github.com/ggerganov/llama.cpp/blob/master/flake.nix) file in the upstream repository. It's much better to use llama as a nix flake, since it is very rapidly evolving. I suggest everyone to try it and report bugs/improvements to the flake.nix file in the upstream repo.
