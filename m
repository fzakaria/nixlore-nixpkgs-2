From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-kafka: init at v0.2.12
Date: Wed, 03 Feb 2021 11:10:51 +0000
Message-ID: <111301.c772428757@nixpkgs.nixlore.dev>
In-Reply-To: <111301@nixpkgs.nixlore.dev>
References: <111301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111301#issuecomment-772428757
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rguevara84 You may override attributes for a specific provider as it is done with `acme`, see

https://github.com/nixos/nixpkgs/blob/993bbf7581527a8be13713e34d495127a9fc88d9/pkgs/applications/networking/cluster/terraform-providers/default.nix#L48-L54
