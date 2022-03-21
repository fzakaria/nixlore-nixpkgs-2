From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.2.5 -> 2.3.1
Date: Mon, 21 Mar 2022 15:19:30 +0000
Message-ID: <163522.c1074031346@nixpkgs.nixlore.dev>
In-Reply-To: <163522@nixpkgs.nixlore.dev>
References: <163522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163522#issuecomment-1074031346
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> note, we only build the cli from now on as i think the other componentes are a bit irelevant to nixos

What if someone is running the server from NixOS? This will be a breaking change for them. Should we split the package into `-cli`, `-server` etc..?
