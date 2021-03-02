From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: add missing dependency
Date: Tue, 02 Mar 2021 21:21:02 +0000
Message-ID: <114888.c789224713@nixpkgs.nixlore.dev>
In-Reply-To: <114888@nixpkgs.nixlore.dev>
References: <114888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114888#issuecomment-789224713
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114888` at dd5f27ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- google-cloud-cpp <https://gist.github.com/0c5ccdd8f796cfb73282178112a56281>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/google-cloud-cpp/default.nix:76:5:
```
   |
76 |     maintainers = with maintainers; [ ];
   |     ^
```
