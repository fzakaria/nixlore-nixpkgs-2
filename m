From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Mon, 04 Sep 2023 17:10:54 +0000
Message-ID: <251397.c1705548673@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-1705548673
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not appear to be weapped in any way. burp runs in a FHSUserEnv which provides missing libraries.

You can test out my working setup with `nixos-rebuild build-vm --flake github:buckley310/nixos-config#testbox`
(The default password is just the username)

![image](https://github.com/NixOS/nixpkgs/assets/2379774/4cc6daad-66b0-4b9f-bd12-d9fb93d4b441)
