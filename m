From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx(Mainline|Quic): 1.25.0 -> 1.25.1
Date: Thu, 29 Jun 2023 08:57:22 +0000
Message-ID: <238788.c1612662357@nixpkgs.nixlore.dev>
In-Reply-To: <238788@nixpkgs.nixlore.dev>
References: <238788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238788#issuecomment-1612662357
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

5 directories, 0 files

[nix-shell:~/.cache/nixpkgs-review/pr-238788]$ \tree ./results/nginxMainline
./results/nginxMainline
├── bin
│   └── nginx
├── conf
│   ├── fastcgi.conf
│   ├── fastcgi.conf.default
│   ├── fastcgi_params
│   ├── fastcgi_params.default
│   ├── koi-utf
│   ├── koi-win
│   ├── mime.types
│   ├── mime.types.default
│   ├── nginx.conf
│   ├── nginx.conf.default
│   ├── scgi_params
│   ├── scgi_params.default
│   ├── uwsgi_params
│   ├── uwsgi_params.default
│   └── win-utf
├── html
│   ├── 50x.html
│   └── index.html
└── sbin -> bin
```
Why is there a symlink called sbin linking to the bin folder?
