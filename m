From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: check for duplicate config keys
Date: Wed, 24 May 2023 11:17:14 +0000
Message-ID: <231467.c1560932540@nixpkgs.nixlore.dev>
In-Reply-To: <231467@nixpkgs.nixlore.dev>
References: <231467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231467#issuecomment-1560932540
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could generate better error messages but I have not the resources to address those before release so I propose we merge this since it's strictly better than the current state, future improvements can be backported. Any objection @nyanotech ?
