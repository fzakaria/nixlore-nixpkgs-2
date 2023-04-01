From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Sat, 01 Apr 2023 07:28:36 +0000
Message-ID: <177952.c1492862960@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1492862960
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess not, I get a similar issue with rust (cargo) when building a subproject which resides inside a git repo with spaces in its name. This is the ouput of the NIX_LDFLAGS variable:
> 
> ```
> -rpath /home/tom/Desktop/Studium/Information Systems Engineering/Mathematische Algorithmen/Praktika/01/outputs/out/lib64 -rpath /home/tom/Desktop/Studium/Information Systems Engineering/Mathematische Algorithmen/Praktika/01/outputs/out/lib -rpath '/home/tom/Desktop/Studium/Information Systems Engineering/Mathematische Algorithmen/Praktika/01/outputs/out/lib' -L/nix/store/w9saki3n1lnm8wlx2hcsv6114q3js9d8-rust-nightly-complete-with-std-2023-03-31/lib -L/nix/store/xh8mdn84clglsa9wygn5a23b5s767fb1-clippy-nightly-complete-with-std-2023-03-31/lib -L/nix/store/w9saki3n1lnm8wlx2hcsv6114q3js9d8-rust-nightly-complete-with-std-2023-03-31/lib -L/nix/store/xh8mdn84clglsa9wygn5a23b5s767fb1-clippy-nightly-complete-with-std-2023-03-31/lib
> ```

Can you share a minimal repro so I can help fixing ?
