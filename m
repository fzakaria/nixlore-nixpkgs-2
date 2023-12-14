From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Thu, 14 Dec 2023 18:15:29 +0000
Message-ID: <253892.c1856354962@nixpkgs.nixlore.dev>
In-Reply-To: <253892@nixpkgs.nixlore.dev>
References: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892#issuecomment-1856354962
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to fix this by removing the SDK hacks. It seems like the newly required libraries are gated on the 11.0 SDKs.
