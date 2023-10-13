From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Fri, 13 Oct 2023 09:45:12 +0000
Message-ID: <260641.c1761229786@nixpkgs.nixlore.dev>
In-Reply-To: <260641@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#issuecomment-1761229786
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
c2cce178faa83b2bf1d9a5693d70b0d231ce66cc is the first bad commit
commit c2cce178faa83b2bf1d9a5693d70b0d231ce66cc
Author: Tobias Mayer <tobim@fastmail.fm>
Date:   Fri Oct 13 10:37:13 2023 +0200

    curl: fixup build on darwin after update
    
    > checking for connect in libraries... cannot find connect
    > configure: error: cannot find connect function in libraries.

 pkgs/tools/networking/curl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)
bisect found first bad commit
