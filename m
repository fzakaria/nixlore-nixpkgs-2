From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Mon, 21 Dec 2020 14:15:20 +0000
Message-ID: <99559.c748995006@nixpkgs.nixlore.dev>
In-Reply-To: <99559@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#issuecomment-748995006
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an update from 2.29.1 to 3.8.0.

@aanderse I had to remove the `MemoryDenyWriteExecute = true;` in order to get OpenJDK to run. Otherwise it would fail with

```sh
OpenJDK 64-Bit Server VM warning: INFO: os::commit_memory(0x00007f9e8b2c3000, 2555904, 1) failed; error='Operation not permitted' (errno=1)
```
