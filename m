From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Tue, 10 May 2022 19:58:41 +0000
Message-ID: <172373.r968338959@nixpkgs.nixlore.dev>
In-Reply-To: <172373@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#pullrequestreview-968338959
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Generally looks good, a couple nits:


To make this complete you should also either wrap it with a `PATH` that provides the dependencies.
Or substitute in place where they're used (the former is probably easier)

```
command_exists 'curl'
command_exists 'nc'
command_exists 'ping'
```
