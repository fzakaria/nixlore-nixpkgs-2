From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken non-mainline kernels
Date: Mon, 20 Mar 2023 11:10:50 +0000
Message-ID: <222035.c1476035917@nixpkgs.nixlore.dev>
In-Reply-To: <222035@nixpkgs.nixlore.dev>
References: <222035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222035#issuecomment-1476035917
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out linux_testing_bcachefs wasn't actually setting its metadata properly, so that's why OfBorg was trying to build it on aarch64 despite it being marked broken.  Should be fixed now.
