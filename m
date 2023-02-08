From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Wed, 08 Feb 2023 15:11:59 +0000
Message-ID: <213983.c1422750846@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1422750846
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't have to do that though. `hardware.steam.enable` enables `driSupport32Bit` internally. Are you sure you set it and it's active in your config?
