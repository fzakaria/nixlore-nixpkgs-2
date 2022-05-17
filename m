From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Tue, 17 May 2022 11:13:28 +0000
Message-ID: <163062.c1128739340@nixpkgs.nixlore.dev>
In-Reply-To: <163062@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#issuecomment-1128739340
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it with the pulumi automation api and it worked. For the legacy usage, it worked but I've hit cornercases where one should add pip to the generated python env (apparently python 3.6 embeds pip but not on nixos with python.withPackages ? https://github.com/pulumi/pulumi/issues/9128)
