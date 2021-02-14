From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 17:44:13 +0000
Message-ID: <108791.c778812538@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778812538
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cry For some reason neither the vst2 or vst3 plugins are working, even though they get synced. I think it might be an issue with my system installed wine. I'll submit my changes anyway so other people can test it out.

You can try running `yabridge-host.exe` manually to see if that is the issue. A plain `yabridge-host.exe` call should print:
```
Usage: yabridge-host.exe <plugin_type> <plugin_location> <endpoint_base_directory>
```
And `yabridge-host.exe foo bar baz` should print:
```
Initializing yabridge host version 3.0.0
Preparing to load <unknown> plugin at 'bar'
Unknown plugin type 'foo'
```
