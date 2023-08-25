From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: remove host header restrictions for blob download
Date: Fri, 25 Aug 2023 03:04:01 +0000
Message-ID: <246647.c1692689176@nixpkgs.nixlore.dev>
In-Reply-To: <246647@nixpkgs.nixlore.dev>
References: <246647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246647#issuecomment-1692689176
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing commits on release-23.05 are
```
9bca13980fae davinci-resolve: remove host header restrictions for blob download
384a9eeee4dd davinci-resolve: update payload request and URL of download
e0d25a052885 davinci-resolve: add missing dependencies to 18.1.4
c4319ac59e90 davinci-resolve: 17.4.3 -> 18.1.4
```
Which includes a major version update that might not be eligible for backport.
