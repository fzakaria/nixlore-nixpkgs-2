From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for redis-commander (Redis management tool in Node.js)
Date: Sun, 20 Nov 2022 15:57:10 +0000
Message-ID: <202039.c1321167062@nixpkgs.nixlore.dev>
In-Reply-To: <202039@nixpkgs.nixlore.dev>
References: <202039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202039#issuecomment-1321167062
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this "just works" with npm

```
nix-shell -p nodejs redis
npm i -g redis-commander
redis-server &
redis-commander &
xdg-open http://127.0.0.1:8081
```
