From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 11:10:51 +0000
Message-ID: <207109.c1366571591@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366571591
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official docker containers, right? That's not nixpkgs-related.
I'm not sure why those wouldn't be working.
Maybe docker itself needs to be added to ``video`` and ``render`` in your nix config?
