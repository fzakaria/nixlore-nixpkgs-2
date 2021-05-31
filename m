From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvfancontrol: init at 0.5.1
Date: Mon, 31 May 2021 12:12:59 +0000
Message-ID: <125070.c851448925@nixpkgs.nixlore.dev>
In-Reply-To: <125070@nixpkgs.nixlore.dev>
References: <125070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125070#issuecomment-851448925
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125070` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nvfancontrol

It builds, but errors with:
```
WARN - No config file found; using default curve
ERROR - Could not get driver version: XNVCTRLIsNvScreen failed; no screens assigned to the NVidia driver
```
And yes, I have a NVidia card.
