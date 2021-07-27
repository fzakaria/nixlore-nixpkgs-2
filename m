From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: succeed mount-pstore.service without backend
Date: Tue, 27 Jul 2021 11:07:15 +0000
Message-ID: <131587.c887421108@nixpkgs.nixlore.dev>
In-Reply-To: <131587@nixpkgs.nixlore.dev>
References: <131587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131587#issuecomment-887421108
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm I've been getting the following error in the last couple of days
```
89ji0y3y98aq4kppbfi01-mount-pstore.sh[3284118]: Persistent Storage backend was not registered in time.
: mount-pstore.service: Main process exited, code=exited, status=1/FAILURE
: mount-pstore.service: Failed with result 'exit-code'.
: Failed to start mount-pstore.service.
```

and this PR removes the ERROR.
