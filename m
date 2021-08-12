From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: `services.nginx.config` documentation is broken
Date: Thu, 12 Aug 2021 05:17:00 +0000
Message-ID: <133584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133584
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Documentation references are broken:
```
Verbatim nginx.conf configuration. This is mutually exclusive to any other config option for nginx.conf except for

    ???
    ???
    ???

If additional verbatim config in addition to other options is needed, ??? should be used instead.
```

https://search.nixos.org/options?channel=unstable&show=services.nginx.config&from=0&size=50&sort=relevance&query=nginx.config

### Notify maintainers
@thoughtpolice  raskin @fpletz @globin @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133584
