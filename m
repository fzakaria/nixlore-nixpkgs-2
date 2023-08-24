From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Thu, 24 Aug 2023 00:53:40 +0000
Message-ID: <249502.r1592595922@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#pullrequestreview-1592595922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation with provision disabled currently fails with 
```
       Failed assertions:
       - influxdb2: provision.organizations.someorg.auths.sometoken: The `operator` and `allAccess` options are mutually exclusive with each other and the granular permission settings.
  ```

My bad, forgot to also modify the specialisation part.
