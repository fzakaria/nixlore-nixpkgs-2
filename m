From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.90.6 -> 1.6.614
Date: Thu, 01 Dec 2022 01:21:36 +0000
Message-ID: <203070.r1200241877@nixpkgs.nixlore.dev>
In-Reply-To: <203070@nixpkgs.nixlore.dev>
References: <203070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203070#pullrequestreview-1200241877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please add something similar to 

``` 
geckodriver = callPackage ../development/tools/geckodriver {
  inherit (darwin.apple_sdk.frameworks) Security;
};
``` 

to the top level
