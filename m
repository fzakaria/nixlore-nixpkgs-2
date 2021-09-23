From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: enable restoring backups bigger than RAM
Date: Thu, 23 Sep 2021 15:47:34 +0000
Message-ID: <139180.c925936939@nixpkgs.nixlore.dev>
In-Reply-To: <139180@nixpkgs.nixlore.dev>
References: <139180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139180#issuecomment-925936939
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7f857f1c32580c056d3b09758f0196a2acae962d/nixos/modules/services/web-apps/discourse.nix#L751 also has to be updated, otherwise the service fails to start. The new line should be
```
chmod -R u+w /tmp/*
```
