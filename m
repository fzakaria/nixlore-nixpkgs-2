From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: miniflare
Date: Mon, 01 Apr 2024 17:42:40 +0000
Message-ID: <176235.c2030230503@nixpkgs.nixlore.dev>
In-Reply-To: <176235@nixpkgs.nixlore.dev>
References: <176235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176235#issuecomment-2030230503
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, is this still an issue since Node.js has pbbly moved on by now?

Curious to see if miniflare (or workerd) have a chance to ever be packaged.  The Cloudflare team seems to put a lot of effort in maintaining their packages and generally deliver high quality.

I'm getting the following error when running their most recent version of wrangler, hence my question here as it looks related since Wrangler now suggests miniflare aka workerd.  Seems related to using their Workers KV stores during local development as `wrangler pages dev` works just fine.

```
errno: -2,
  code: 'ENOENT',
  syscall: 'spawn /home/***/node_modules/@cloudflare/workerd-linux-64/bin/workerd',
  path: '/home/***/node_modules/@cloudflare/workerd-linux-64/bin/workerd',
  spawnargs: [
    'serve',
    '--binary',
    '--experimental',
    '--socket-addr=entry=localhost:8787',
    '--external-addr=loopback=localhost:43731',
    '--control-fd=3',
    '-'
  ]
```

See also #235329

Stumbled upon this during troubleshooting a fresh Svelte project with their adapter-cloudflare
