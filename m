From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: fix icon path
Date: Mon, 20 Dec 2021 13:22:06 +0000
Message-ID: <151366.c997920773@nixpkgs.nixlore.dev>
In-Reply-To: <151366@nixpkgs.nixlore.dev>
References: <151366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151366#issuecomment-997920773
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build result looks a bit too messy I think... At least I guess the empty `usr` directory can be removed, any thoughts?

```
$ ls ./result 
bin                     chrome_crashpad_handler  libEGL.so     libvk_swiftshader.so  LICENSES.chromium.html  resources.pak      standard-notes      usr
chrome_100_percent.pak  chrome-sandbox           libffmpeg.so  libvulkan.so.1        locales                 share              standard-notes.png  v8_context_snapshot.bin
chrome_200_percent.pak  icudtl.dat               libGLESv2.so  LICENSE.electron.txt  resources               snapshot_blob.bin  swiftshader         vk_swiftshader_icd.json
```
