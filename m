From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx: 0.pre+date=2021-10-09 -> unstable-2023-06-05
Date: Sat, 10 Jun 2023 15:37:07 +0000
Message-ID: <237058.c1585708372@nixpkgs.nixlore.dev>
In-Reply-To: <237058@nixpkgs.nixlore.dev>
References: <237058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237058#issuecomment-1585708372
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the produced binary creates a window that shows this text before promptly exiting:
```
warning: No TTY for interactive shell (tcgetpgrp failed)
setpgid: Inappropriate ioctl for device
```

None of the alternative `CTX_BACKEND`s seem to work either.
The previous version exhibits the same behavior though.
