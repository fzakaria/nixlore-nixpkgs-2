From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 11:09:00 +0000
Message-ID: <117073.c803556172@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#issuecomment-803556172
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal config file I found to be able to start the daemon locally without it trying to do stuff relative to the nix storepath:
```
<path runtimedir=".">
<pid file="./pidfile">
```
