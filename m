From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-java-format: fix for jdk 16
Date: Thu, 30 Sep 2021 06:21:02 +0000
Message-ID: <139997.c930824954@nixpkgs.nixlore.dev>
In-Reply-To: <139997@nixpkgs.nixlore.dev>
References: <139997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139997#issuecomment-930824954
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs without problems.

```
[nix-shell:~/.cache/nixpkgs-review/pr-139997]$ google-java-format -r LocalThroughput.java

[nix-shell:~/.cache/nixpkgs-review/pr-139997]$ echo $?
0
```
