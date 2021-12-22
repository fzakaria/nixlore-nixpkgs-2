From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2 service: don't use dynamic user
Date: Wed, 22 Dec 2021 11:42:12 +0000
Message-ID: <151613.c999512817@nixpkgs.nixlore.dev>
In-Reply-To: <151613@nixpkgs.nixlore.dev>
References: <151613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151613#issuecomment-999512817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following stock debian unit file sounds resonable, and there is actually not that much benefit using `DynamicUser` here, I would be happy to approve these changes if it does solve your problem. However, I'm more interested in the root cause of it, and if we can solve it in other ways, like setting the correct `WorkingDirectory`.
