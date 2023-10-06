From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix tests defined with pkgs.nixosTest
Date: Fri, 06 Oct 2023 12:55:44 +0000
Message-ID: <259318.c1750631228@nixpkgs.nixlore.dev>
In-Reply-To: <259318@nixpkgs.nixlore.dev>
References: <259318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259318#issuecomment-1750631228
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraConfigurations` should apply separately to every node though? Anyway, I just realized this won't actually work correctly... I've got another idea though.
