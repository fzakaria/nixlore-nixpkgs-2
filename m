From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 23:44:04 +0000
Message-ID: <228002.c1530586008@nixpkgs.nixlore.dev>
In-Reply-To: <228002@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#issuecomment-1530586008
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used `tmpfiles` to create the `dataDir` and `${dataDir}/config`. I set them to be `750`, does that look good? Or should I use `700` instead?
