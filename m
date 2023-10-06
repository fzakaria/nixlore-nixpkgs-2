From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix tests defined with pkgs.nixosTest
Date: Fri, 06 Oct 2023 13:19:55 +0000
Message-ID: <259318.c1750671478@nixpkgs.nixlore.dev>
In-Reply-To: <259318@nixpkgs.nixlore.dev>
References: <259318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259318#issuecomment-1750671478
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `extraConfigurations` should apply separately to every node though? Anyway, I just realized this won't actually work correctly... I've got another idea though.

You mean `_module.args`, depends if you define it in a node or in `defaults`. You can also do it through `node.specialArgs`.
