From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 13:54:55 +0000
Message-ID: <108262.c753620774@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753620774
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse `/nix/store/vc7rr3jz8mnvhl1ii6zj1bkwvhcs2jwm-php-with-extensions-7.4.12/bin/php -m` shows:

```
# /nix/store/vc7rr3jz8mnvhl1ii6zj1bkwvhcs2jwm-php-with-extensions-7.4.12/bin/php -m
free(): invalid pointer
Aborted (core dumped)
```

@Ma27 I did run `nix-shell` with `--pure`, and it fails the same way. Using `env USE_ZEND_ALLOC=0 php -v` still fails with the same error.

My server is running on hetzner cloud. So I don't think it would be possible to export the VM as a qcow image :(
