From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Sat, 15 Aug 2020 11:31:10 +0000
Message-ID: <94022.c674385613@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-674385613
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the outcome of this conversation `nixops` may need to be updated:
```
    deployment.targetHost = mkDefault config.networking.hostName;
```

This default value should be updated to include the domain now as well.
