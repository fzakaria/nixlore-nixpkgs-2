From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Thu, 12 Oct 2023 14:49:17 +0000
Message-ID: <260492.c1759762459@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#issuecomment-1759762459
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have multiple concerns about this:

1. When installing `projecteur`, how the lambda user is supposed to know that it contains custom `udev` rules?
2. In case of installing a program containing `udev` rules, how to make sure that the use is aware on how to enable them ?

Edit:

![image](https://github.com/NixOS/nixpkgs/assets/252042/7bc621c2-caa7-4cf9-b479-facdfc0bd30b)
