From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] gitlab: 13.6.7 -> 13.8.6
Date: Fri, 19 Mar 2021 00:26:23 +0000
Message-ID: <116802.c802411150@nixpkgs.nixlore.dev>
In-Reply-To: <116802@nixpkgs.nixlore.dev>
References: <116802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116802#issuecomment-802411150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116802` at e974525c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build (new failures):

- gitaly <https://gist.github.com/ddf48b4e933c0a99d6b55a34f5e6206f>
- gitlab <https://gist.github.com/ba281859e3f2b13cbc98cd41350c93ea>
- gitlab-ee <https://gist.github.com/8d988377f12574ceb8ca0ec4221005fe>

  2 packages built successfully:

- gitlab-shell <https://gist.github.com/1c3e8113de84b1bb26d2d3af93ca6f4a>
- gitlab-workhorse <https://gist.github.com/d85587c61d8ef8dc5b4bd6a3cd8c1dc7>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitaly/default.nix:30:23:
```
   |
30 |           patches = [ ../fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitlab-shell/default.nix:15:15:
```
   |
15 |   patches = [ ./remove-hardcoded-locations.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 116802` at e974525c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build (new failures):

- gitaly <https://gist.github.com/b26b244cc328c57af5c496dc0b45237c>
- gitlab <https://gist.github.com/abc3b5feaac187b662f6b1abaedeaff9>
- gitlab-ee <https://gist.github.com/437baee5e16a45d63c4e5771e1a8c026>

  2 packages built successfully:

- gitlab-shell <https://gist.github.com/2d77f0c7fd7aee4b6dd5c2e29d468c51>
- gitlab-workhorse <https://gist.github.com/9ff93fc1b8279133410939f23efde00f>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitaly/default.nix:30:23:
```
   |
30 |           patches = [ ../fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitlab-shell/default.nix:15:15:
```
   |
15 |   patches = [ ./remove-hardcoded-locations.patch ];
   |               ^
```
