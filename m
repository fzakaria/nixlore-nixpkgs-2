From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable evaluation broken on Hydra (error: [json.exception.type_error.302] type must be string, but is null)
Date: Tue, 26 Oct 2021 04:21:45 +0000
Message-ID: <142918.c951545839@nixpkgs.nixlore.dev>
In-Reply-To: <142918@nixpkgs.nixlore.dev>
References: <142918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142918#issuecomment-951545839
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - if I understand correctly, this eval failure is in a nixos module, which snuck by ofborg (it only checks packages). Also nixpkgs-unstable is chugging along happily, as the issue only affects nixos-unstable.
