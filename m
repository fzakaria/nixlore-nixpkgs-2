From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sun, 16 Apr 2023 14:09:55 +0000
Message-ID: <226357.c1510391296@nixpkgs.nixlore.dev>
In-Reply-To: <226357@nixpkgs.nixlore.dev>
References: <226357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226357#issuecomment-1510391296
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found the issue. It's in the `tools.nix`. I just needed to add the `stdenv.cc.cc` dependency. I'll create the PR soon :)
