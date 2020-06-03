From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpExtensions.phar: Not supported gzip compression and OpenSSL signatures
Date: Wed, 03 Jun 2020 20:32:08 +0000
Message-ID: <89442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89442
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not supported gzip compression and OpenSSL signatures on phar package
```
phar version
PHP Version:               7.4.6
phar.phar version:         $Id: 341e5f3465f7f0cabb2fbde9d0551527ec7e8da3 $
Phar EXT version:          7.4.6
Phar API version:          1.1.1
Phar-based phar archives:  enabled
Tar-based phar archives:   enabled
ZIP-based phar archives:   enabled
gzip compression:          disabled
bzip2 compression:         disabled
supported signatures:      MD5, SHA-1, SHA-256, SHA-512
```
before update
```
PHP Version:               7.4.6
phar.phar version:         $Id: 341e5f3465f7f0cabb2fbde9d0551527ec7e8da3 $
Phar EXT version:          7.4.6
Phar API version:          1.1.1
Phar-based phar archives:  enabled
Tar-based phar archives:   enabled
ZIP-based phar archives:   enabled
gzip compression:          enabled
bzip2 compression:         disabled
supported signatures:      MD5, SHA-1, SHA-256, SHA-512, OpenSSL

```

cc @NixOS/php

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89442
