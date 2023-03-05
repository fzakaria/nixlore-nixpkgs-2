From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trealla: only put valgrind in checkInputs if not darwin
Date: Sun, 05 Mar 2023 15:34:43 +0000
Message-ID: <219568.c1455124414@nixpkgs.nixlore.dev>
In-Reply-To: <219568@nixpkgs.nixlore.dev>
References: <219568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219568#issuecomment-1455124414
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff LGTM. I suggest rebasing this branch to combine both commits in this PR into one commit that has the message

```
trealla: only put valgrind in checkInputs if not aarch64-darwin

because valgrind does not work on Apple Silicon
```

In line with https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages
