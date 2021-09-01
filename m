From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Wed, 01 Sep 2021 10:32:07 +0000
Message-ID: <103940.c910153737@nixpkgs.nixlore.dev>
In-Reply-To: <103940@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#issuecomment-910153737
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could get the runtime version with something like this, if that's the problem:
```sh
dotnet --list-runtimes | grep -Po '^Microsoft.NETCore.App \K.*?(?= )'
```
