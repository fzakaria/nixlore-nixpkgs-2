From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove -march=native
Date: Thu, 24 Nov 2022 15:19:31 +0000
Message-ID: <202687.c1326585122@nixpkgs.nixlore.dev>
In-Reply-To: <202687@nixpkgs.nixlore.dev>
References: <202687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202687#issuecomment-1326585122
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These impure flags should have been handled by the cc-wrapper:
https://github.com/NixOS/nixpkgs/blob/20193b6d86ff3859aac9ab5855bb3e7c0688f5f9/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L108-L121
