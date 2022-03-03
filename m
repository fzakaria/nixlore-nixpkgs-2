From: "page-down" <page-down@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.24.2 -> 0.24.4
Date: Thu, 03 Mar 2022 11:57:23 +0000
Message-ID: <162215.c1057969939@nixpkgs.nixlore.dev>
In-Reply-To: <162215@nixpkgs.nixlore.dev>
References: <162215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162215#issuecomment-1057969939
X-GitHub-Login: page-down
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi

This should be updated to `fish2` (the second version of fish completion).
In terms of style, the `+complete` namespace is recommended. (Without the space in between. (Just a suggestion, consistent with all styles in the official documentation.)
```text
installShellCompletion --cmd kitty \
...
--fish <("$out/bin/kitty" + complete setup fish) \
```
