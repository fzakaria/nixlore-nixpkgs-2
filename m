From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/build: enable cross builds
Date: Sat, 08 May 2021 12:05:38 +0000
Message-ID: <122177.c835330121@nixpkgs.nixlore.dev>
In-Reply-To: <122177@nixpkgs.nixlore.dev>
References: <122177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122177#issuecomment-835330121
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new argument forwarding also has the advantage to allow passing
```
{  config = {};  overlays = []; }
```
to the pkgs import to avoid building local drvs.
Maybe we should document this or even set it as a default.
