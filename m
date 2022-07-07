From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rapid-photo-downloader: 0.9.18 -> 0.9.33
Date: Thu, 07 Jul 2022 18:58:43 +0000
Message-ID: <180566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180566
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes


rapid-photo-downloader was failing at start with: 

```
typeError: setInterval(self, int): argument 1 has unexpected type 'float'
```

bumping version resolved the issue.

https://damonlynch.net/rapid/changelog.html

@jfrankenau 

###### Things done

- Built on platform(s)
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180566
base-commit: ec92e5a7acd64d88393a4c67541318e2279c2cb5
