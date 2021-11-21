From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwtwidgets: remove builder.sh
Date: Sun, 21 Nov 2021 11:40:46 +0000
Message-ID: <146755.r811910774@nixpkgs.nixlore.dev>
In-Reply-To: <146755@nixpkgs.nixlore.dev>
References: <146755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146755#pullrequestreview-811910774
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that the output is the same as `master`.

```
# this PR
[nix-shell:~/.cache/nixpkgs-review/pr-146755]$ sha256sum ./results/gwtwidgets/share/java/gwt-widgets-0.2.0.jar
14e29b32217bc6dfd745a0b25e29c61e1f1ad30625b3b3f2165e78dc9584e186  ./results/gwtwidgets/share/java/gwt-widgets-0.2.0.jar

# master
$ sha256sum ./result/share/java/gwt-widgets-0.2.0.jar
14e29b32217bc6dfd745a0b25e29c61e1f1ad30625b3b3f2165e78dc9584e186  ./result/share/java/gwt-widgets-0.2.0.jar
```

There are no other files in the derivation.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
