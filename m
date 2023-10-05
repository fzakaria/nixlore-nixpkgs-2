From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Thu, 05 Oct 2023 10:21:56 +0000
Message-ID: <242439.c1748608773@nixpkgs.nixlore.dev>
In-Reply-To: <242439@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#issuecomment-1748608773
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have converted this PR to draft because I want to see if I can package volare as a flake and still have it easy to use in NixOS, without duplicating too much of the sway infrastructure.

This might still need some generalization in the sway wrapper such as https://github.com/NixOS/nixpkgs/pull/259158 (doing it just with overrides seems rather complex)

will close this PR if I'm successful in achieving it with a flake.
