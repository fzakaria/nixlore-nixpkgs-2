From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geogebra6: installation fails because Electron 6.1.12 is EOL
Date: Wed, 01 Dec 2021 14:01:35 +0000
Message-ID: <148141.c983669038@nixpkgs.nixlore.dev>
In-Reply-To: <148141@nixpkgs.nixlore.dev>
References: <148141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148141#issuecomment-983669038
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On arch the package uses electronic so I'll change it to use that

Until then you can add
`NIXPKGS_ALLOW_INSECURE=1` in front of the command
