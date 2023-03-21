From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libreoffice-fresh: 7.4.2.3 -> 7.5.2.2
Date: Tue, 21 Mar 2023 17:26:33 +0000
Message-ID: <221192.c1478308870@nixpkgs.nixlore.dev>
In-Reply-To: <221192@nixpkgs.nixlore.dev>
References: <221192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221192#issuecomment-1478308870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally all tests that are not disabled pass. Anyone have an idea what to do regarding the following build error reported by ofborg?

```
error: cycle detected in build of '/nix/store/ify4hkrn7qvfd8flijshwkbim8xsdkvh-libreoffice-7.5.2.1.drv' in the references of output 'dev' from output 'out'
```
