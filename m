From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 20:10:40 +0000
Message-ID: <96191.c681098081@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681098081
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If remove `--http-...-temp-path` error:
```
2020/08/26 22:45:35 [emerg] 61749#61749: mkdir() "/nix/store/7qqpa9s9jlb2lmc1firniv4bkjxafj1l-nginx-1.19.2/client_body_temp" failed (30: Read-only file system)
```
Need running nginx with `-p /custom_folder`
