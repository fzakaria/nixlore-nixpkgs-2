From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kind.sigs.k8s.io do not work properly with rootless containers
Date: Fri, 03 Feb 2023 16:00:04 +0000
Message-ID: <214343.c1416069933@nixpkgs.nixlore.dev>
In-Reply-To: <214343@nixpkgs.nixlore.dev>
References: <214343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214343#issuecomment-1416069933
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working properly with:

```
  virtualisation = {
    docker = {
      enable = true;
      storageDriver = "btrfs";
      rootless = {
        enable = false;
        setSocketVariable = true;
      };
    };
```
