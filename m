From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sun, 03 Jul 2022 05:37:16 +0000
Message-ID: <176140.c1173015791@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1173015791
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I think using a `licenses.unfree` `fetchurl` for both M&P and the full version is technically fine, I do think it violates the spirit of the license, and it'd probably be preferable to use `fetchurl` for M&P and `requireFile` for the full version. However, without any additional steps, they would have the same hash. Something like what I proposed in https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581399903 would solve this.
