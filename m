From: "gruhn" <gruhn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helix additional language config fails because it cannot write to nix store
Date: Thu, 02 Mar 2023 22:23:03 +0000
Message-ID: <217860.c1452638037@nixpkgs.nixlore.dev>
In-Reply-To: <217860@nixpkgs.nixlore.dev>
References: <217860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217860#issuecomment-1452638037
X-GitHub-Login: gruhn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here

### Edit: 

Actually, since nix store is immuable, this is probably working as intended. The Helix people have issues for that: 

https://github.com/helix-editor/helix/issues/3310
https://github.com/helix-editor/helix/issues/3346
