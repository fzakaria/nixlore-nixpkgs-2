From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter: Name or service not known
Date: Thu, 01 Jun 2023 15:20:47 +0000
Message-ID: <235359.c1572257117@nixpkgs.nixlore.dev>
In-Reply-To: <235359@nixpkgs.nixlore.dev>
References: <235359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235359#issuecomment-1572257117
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try restarting the nitter service after networking is online. I believe the issue here is that nitter is trying to receive tokens while it doesn't have network access
