From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 20 Sep 2021 06:26:26 +0000
Message-ID: <102547.c922665495@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-922665495
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted `.config/pipewire` and `.local/state/pipewire`. Rebooted.

```
pw-play Downloads/file_example_WAV_1MG.wav
stream node 4294967295 error: wrong resource type/version
remote error: id=3 seq:4 res:-71 (Protocol error): wrong resource type/version
remote error: id=0 seq:5 res:-2 (No such file or directory): unknown resource 3 op:2
```
