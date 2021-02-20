From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Sat, 20 Feb 2021 09:46:40 +0000
Message-ID: <101281.c782596814@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-782596814
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xow NixOS module is fixed now. The problem was that NixOS specifically bypasses the Install section of service files and the module wasn't setting WantedBy for the service explicitly.
