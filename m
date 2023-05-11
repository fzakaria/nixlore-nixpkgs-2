From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_0: unpin openssl_1_1
Date: Thu, 11 May 2023 12:05:07 +0000
Message-ID: <229890.c1543875621@nixpkgs.nixlore.dev>
In-Reply-To: <229890@nixpkgs.nixlore.dev>
References: <229890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229890#issuecomment-1543875621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of `rubyPackages_3_0.nokogiri` on all four platforms. Log: 
https://hydra.nixos.org/build/219301132/nixlog/1/tail

/cc #231026  Around a hundred builds are reported as caused by this, currently.
