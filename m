From: "halictuz" <halictuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: Caddyfile input is not formatted
Date: Wed, 15 Feb 2023 22:12:02 +0000
Message-ID: <216149.c1432113944@nixpkgs.nixlore.dev>
In-Reply-To: <216149@nixpkgs.nixlore.dev>
References: <216149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216149#issuecomment-1432113944
X-GitHub-Login: halictuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on 2.6.3 docker version and still have this issue when I try to use docker exec to reload caddyfile:


```
{"level":"info","ts":1676499055.4100943,"msg":"using adjacent Caddyfile"}
{"level":"warn","ts":1676499055.4222744,"msg":"Caddyfile input is not formatted; run the 'caddy fmt' command to fix inconsistencies","adapter":"caddyfile","file":"Caddyfile","line":11}

```

and when I try to do "fmt" it ends with: 

`Error: Caddyfile:11: Caddyfile input is not formatted`

edit: also happens when I try it directly on the docker container console.
