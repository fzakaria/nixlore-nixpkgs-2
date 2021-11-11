From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 11 Nov 2021 13:45:27 +0000
Message-ID: <131891.c966314427@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-966314427
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also this process should be opt-in. So users have to specify they want this behaviour.

I don't think this needs to be opt in, by adding it as an additional output it's backwards compatible, and it's very small both in terms of the bytes added to the nar and the additional time it takes, and I think almost everyone using nix on darwin would expect darwin application to come in an application bundle, and many of them already do.
