From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easypdkprog: init at 1.2
Date: Sun, 28 Jun 2020 05:38:26 +0000
Message-ID: <91671.r438745043@nixpkgs.nixlore.dev>
In-Reply-To: <91671@nixpkgs.nixlore.dev>
References: <91671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91671#pullrequestreview-438745043
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Starts to look good! I added another suggestion to merge `postInstall` (which was currently not working) and `installPhase`. `postInstall` is typically only useful when you use an unchanged `installPhase`.

Could you split the change where you add yourself to `maintainers.nix` to a separate commit with the following message?

```
maintainers: add david-sawatzke
```

This commit should be ordered before the commit where you add the derivation.

Let me know if you need any help!
