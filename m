From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 11:49:33 +0000
Message-ID: <109561.r588470731@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#pullrequestreview-588470731
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach From my side this looks great I only noticed a tiny documentation error. Also personally I would have used `RuntimeDirectory/RuntimeDirectoryMode` for the config file so that way it gets cleaned up after the service stops. Though it's probably not a big deal if `substenv` can overwrite the file. I'll try and test it out on my own machine in the evening.

Either way, I don't have merging rights so maybe @Infinisil could take another look now that the secret configuration problem has been resolved.
