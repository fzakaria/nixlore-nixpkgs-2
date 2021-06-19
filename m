From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_mangohud:_0.6.1_=E2=86=92_0.6.3?=
Date: Sat, 19 Jun 2021 22:48:15 +0000
Message-ID: <127469.r687854694@nixpkgs.nixlore.dev>
In-Reply-To: <127469@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469#pullrequestreview-687854694
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

took me a second to get wayland running, but yeah works with wayland yay!

I think my wattage isn't being displayed correctly ^^ but since mangohud doesnt complain I assume the issue is elsewhere.

Switched to nvidia, so just now noticing that gpu utilization isn't being displayed, see also
https://github.com/NixOS/nixpkgs/pull/95225#pullrequestreview-468429627
```
...
MANGOHUD: Failed to open 64bit libnvidia-ml.so.1: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
MANGOHUD: Failed to load NVML
MANGOHUD: Failed to open 64bit libXNVCtrl.so.0: libXNVCtrl.so.0: cannot open shared object file: No such file or directory
MANGOHUD: XNVCtrl loader failed to load
MANGOHUD: Uploading is disabled (permit_upload = 0)
MANGOHUD: No battery found
```

but I guess that's stuff for another PR ^^

![mangohud](https://user-images.githubusercontent.com/5024958/122657148-2653ef80-d161-11eb-8316-c48253e6697d.png)

Reviewed-by: zeratax <zeratax@users.noreply.github.com>
