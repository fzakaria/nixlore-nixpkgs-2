From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_vikunja-api_0.20.4_=E2=86=92_0.21.0,_vikunj?= =?utf-8?q?a-frontend_0.20.5_=E2=86=92_0.21.0?=
Date: Fri, 18 Aug 2023 16:29:32 +0000
Message-ID: <249649.c1684158336@nixpkgs.nixlore.dev>
In-Reply-To: <249649@nixpkgs.nixlore.dev>
References: <249649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249649#issuecomment-1684158336
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating vikunja-api fails to realize the vendor FOD.

```
code.vikunja.io/api/pkg/version imports
        code.vikunja.io/api/pkg/swagger: no required module provides package code.vikunja.io/api/pkg/swagger; to add it:
        go get code.vikunja.io/api/pkg/swagger
```

I [asked](https://matrix.to/#/!dCRiCiLaCCFVNlDnYs:matrix.org/$vduk78RZbUjfDF8w6U3vOG2JuK2KXW7X2HbxKi2Hw0g?via=matrix.org&via=projectsegfau.lt&via=tchncs.de) in the upstream chat and @kolaente mentioned we should use `mage do-the-swag` before building, or use `mage build`.

I won't have time to dig into this in the foreseeable future.
