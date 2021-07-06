From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: override requirements
Date: Tue, 06 Jul 2021 00:08:46 +0000
Message-ID: <129169.r699452065@nixpkgs.nixlore.dev>
In-Reply-To: <129169@nixpkgs.nixlore.dev>
References: <129169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129169#pullrequestreview-699452065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use
```
python3.override {
  packageOverrides = ...
}
```
