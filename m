From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: 3.5.0 -> 3.6.0
Date: Mon, 02 Nov 2020 19:04:44 +0000
Message-ID: <102465.c720665990@nixpkgs.nixlore.dev>
In-Reply-To: <102465@nixpkgs.nixlore.dev>
References: <102465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102465#issuecomment-720665990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102465` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jenkins-job-builder (python38Packages.jenkins-job-builder)

  1 package built:

- python37Packages.jenkins-job-builder
```
builder for '/nix/store/nrz72qz14f07x24dw6iy4hz2ad9ix3rx-python3.8-python-jenkins-1.7.0.drv' failed with exit code 1; last 10 log lines:                                                          self.server_bind()                                                                                                                                                                        File "/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind                                                                      self.socket.bind(self.server_address)                                                                                                                                                   PermissionError: [Errno 1] Operation not permitted                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ----------------------------------------------------------------------                                                                                                                      Ran 600 tests in 20.919s                                                                                                                                                                                                                                                                                                                                                                FAILED (errors=2)                                                                                                                                                                         cannot build derivation '/nix/store/a00mrlrj1667f4lv84p0xviyy25c1dn8-python3.8-jenkins-job-builder-3.6.0.drv': 1 dependencies couldn't be built                                             cannot build derivation '/nix/store/hbhj9bk3gknkac5mn7i8ch8585zhbfld-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 14 copied (2.7 MiB), 0.6 MiB DL]
error: build of '/nix/store/hbhj9bk3gknkac5mn7i8ch8585zhbfld-env.drv' failed
```
