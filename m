From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smartmontools requires insecure version of openssl on darwin
Date: Thu, 25 Mar 2021 12:04:26 +0000
Message-ID: <117583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117583
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing smartmontools on darwin requires
```
    permittedInsecurePackages = [ "openssl-1.0.2u" ];
```

I have traced it to requiring `network_cmds`. @matthewbauer sorry to bother you with this, but is there a chance that openssl version can be updated there? Just wondering

maintainers:

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117583
