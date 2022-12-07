From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains: update IDEs to latest release
Date: Wed, 07 Dec 2022 09:31:33 +0000
Message-ID: <201931.c1340649526@nixpkgs.nixlore.dev>
In-Reply-To: <201931@nixpkgs.nixlore.dev>
References: <201931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201931#issuecomment-1340649526
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dritter It was unable to find `Gateway.app`. this diff makes it able to find it:

It was related to the product name, JetBrains hasn't been very consistent with their naming conventions especially for the EAP channel for Gateway. I suppose the product is somewhat stable and they have since pushed a recent version to release channel. I've switched to that to sidestep the naming issues, keeping inline with the rest of the IDEs to use the release channel.

Do test it again on aarch64-darwin and let me know if it works.
