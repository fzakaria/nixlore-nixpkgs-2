From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove -march=native
Date: Thu, 24 Nov 2022 15:21:12 +0000
Message-ID: <202687.c1326586907@nixpkgs.nixlore.dev>
In-Reply-To: <202687@nixpkgs.nixlore.dev>
References: <202687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202687#issuecomment-1326586907
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These impure flags should have been handled by the cc-wrapper:
> 
> https://github.com/NixOS/nixpkgs/blob/20193b6d86ff3859aac9ab5855bb3e7c0688f5f9/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L108-L121

Nice to know, but I think it is still worth to remove those just to make sure that nobody will follow the same.
