From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: systemctl reload transmission fails with Permissioned denied
Date: Sun, 29 Aug 2021 03:09:54 +0000
Message-ID: <135695.c907721573@nixpkgs.nixlore.dev>
In-Reply-To: <135695@nixpkgs.nixlore.dev>
References: <135695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135695#issuecomment-907721573
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to test nixos modules (unlike packages) so I'm not sure if #96655 fixes the issue I saw.  My hypothesis was just that `${pkgs.coreutil}`  was an inaccessible path here, but I could be wrong here since I didn't do any further digging.
