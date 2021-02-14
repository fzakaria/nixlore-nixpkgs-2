From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 18:03:57 +0000
Message-ID: <108791.c778815578@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778815578
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark That indeed seems to work as expected, that's great news! If you start REAPER with `env YABRIDGE_DEBUG_LEVEL=1 YABRIDGE_DEBUG_FILE=/tmp/yabridge.log reaper` and then take a look at `/tmp/yabridge.log` after trying to scan/load a plugin then you'll probably be able to figure out what's wrong very quickly.
