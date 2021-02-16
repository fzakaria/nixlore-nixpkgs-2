From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution: 3.38.3 -> 3.38.4
Date: Tue, 16 Feb 2021 19:53:42 +0000
Message-ID: <113329.c780079797@nixpkgs.nixlore.dev>
In-Reply-To: <113329@nixpkgs.nixlore.dev>
References: <113329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113329#issuecomment-780079797
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113329` at a429b3f0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- almanah <https://gist.github.com/f451cc27188885a38acbe419354d08e5>
- evolution <https://gist.github.com/b2f693c1b35a430860d4e5008fb647c3>
- evolution-ews <https://gist.github.com/90d7cd3b95194323b511e6aa74eb56ee>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mailreaders/evolution/evolution/default.nix:117:5:
```
    |
117 |     ./moduledir_from_env.patch
    |     ^
```
