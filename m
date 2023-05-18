From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 20:35:52 +0000
Message-ID: <232679.c1553613907@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553613907
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a massive breakage for people having `systemService = false;` in their configuration…
> 
> No matter what I do I cannot get syncthing-init to start.

I guess the quickfix would be to set syncthing-init not if systemService = false is set. I will prepare a PR for that
