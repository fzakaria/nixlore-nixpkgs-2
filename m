From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:27:31 +0000
Message-ID: <162460.c1056452410@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056452410
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failing derivation here is `line-messenger-app.desktop`, which presumably originates in your config somewhere, as it's not in nixpkgs.

Wow. You are 100% correct. These `--show-trace`s are so long and convoluted compared to any other language I've used that I find it next to impossible to read them. I just pulled latest `nixpkgs` to update this other derivation and missed it.
