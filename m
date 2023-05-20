From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Sat, 20 May 2023 23:32:09 +0000
Message-ID: <222932.c1556042368@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1556042368
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sandydoo We determined the evaluation error came from here: https://github.com/NixOS/nixpkgs/blob/628d4bb6e9f4f0c30cfd9b23d3c1cdcec9d3cb5c/nixos/modules/services/monitoring/datadog-agent.nix#L264
Did we mess that up somehow?
