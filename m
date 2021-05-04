From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Tue, 04 May 2021 20:26:53 +0000
Message-ID: <114419.c832220459@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-832220459
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think any appservice based on matrix-appservice-bridge could use a module, every bridge based on that library has so many differences so I had no way to create a good `format` for that. But also modules could document specific options and just pass those settings along to this module. 
Overall most appservices don't have enough differences from their relevant `format` to deserve their own module - ie mx-puppet bridges and mautrix bridges are very good at following a standard format.
