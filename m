From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.1.0 -> 0.2.0
Date: Thu, 17 Feb 2022 07:45:21 +0000
Message-ID: <160432.r885546912@nixpkgs.nixlore.dev>
In-Reply-To: <160432@nixpkgs.nixlore.dev>
References: <160432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160432#pullrequestreview-885546912
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use:
```
  passthru.tests = {
    version = testVersion { package = alejandra; };
  };
```
