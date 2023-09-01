From: "Luabee" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: use multiple outputs
Date: Fri, 01 Sep 2023 21:16:47 +0000
Message-ID: <220220.c1703328182@nixpkgs.nixlore.dev>
In-Reply-To: <220220@nixpkgs.nixlore.dev>
References: <220220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220220#issuecomment-1703328182
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems be a worthwhile change:
> 
> ```fish
> > du -d 2 (nix build --print-out-paths .#abseil-cpp) | column -t              
> 4,411,392  /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3/include/absl
> 4,411,392  /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3/include
> 143,360    /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3/lib/cmake
> 733,184    /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3/lib/pkgconfig
> 4,321,280  /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3/lib
> 8,732,672  /nix/store/cr5gla9i6bkfpj20na3m2vfaswp5bf2r-abseil-cpp-20230125.3
> ```
> 
> Can you update it to include `202301` and `202308`?

I only see `202103`, `202111`, and `202206`. Where are the files for those releases?
