From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Sun, 19 Feb 2023 17:02:36 +0000
Message-ID: <216673.c1436039232@nixpkgs.nixlore.dev>
In-Reply-To: <216673@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#issuecomment-1436039232
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Cardinal --help
Failed to load JACK DLL, reason:
libjack.so.0: cannot open shared object file: No such file or directory
Failed to create the JACK client, reason was:
Communication error with the JACK server.
```
looks like there is a missing dependency on jack
