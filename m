From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Fri, 11 Feb 2022 22:18:35 +0000
Message-ID: <143134.c1036681379@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1036681379
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only added module suport for the web application.

But we didn't package the webui AFAIU, is that correct? That seems like a big loss.

```
 INFO     ┝━ 💬 [request.info]: Request received | src: "fd42:23:42:b864:7285:c2ff:fe67:b6c9" | http.host: "idm.lossy.network" | http.method: "GET" | path: "/pkg/bundle.js"
 WARN     ┕━ 🚧 [request.warn]: Client error --> Response sent | status: 404 - Not Found
```
