From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.photoprism: Rotating images fails.
Date: Mon, 14 Aug 2023 18:40:27 +0000
Message-ID: <249120.c1677876847@nixpkgs.nixlore.dev>
In-Reply-To: <249120@nixpkgs.nixlore.dev>
References: <249120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249120#issuecomment-1677876847
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, reading that thread the reason is probably because I have disabled the DynamicUser feature so that I could give it access to my photos directory. (I am using POSIX ACLs to manage access to that).
