From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swayhide: init at 0.2.1
Date: Fri, 18 Nov 2022 22:06:15 +0000
Message-ID: <201793.c1320578667@nixpkgs.nixlore.dev>
In-Reply-To: <201793@nixpkgs.nixlore.dev>
References: <201793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201793#issuecomment-1320578667
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently does not build in CI:

```
error: hash mismatch in fixed-output derivation '/nix/store/arfvvg4hhyhzli1vkr185m6zi6gm56z4-swayhide-0.2.1-vendor.tar.gz.drv':
         specified: sha256-N3fuBnz8kKO5ncwbVx7ED4ufmXoTY6zNiW+8UcJigCA=
            got:    sha256-zsWixMdh5QHzjG8OdYVXQqjjuBDhTeqX7iAFeOyEOCk=
```

(See GH check logs for a full build log.)
