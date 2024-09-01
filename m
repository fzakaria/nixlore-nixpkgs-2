From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Sun, 01 Sep 2024 17:53:43 +0000
Message-ID: <219169.c2323441373@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-2323441373
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vlaci there might be a dead link as a source for the current version : 
![image](https://github.com/user-attachments/assets/be4340de-ceed-415a-a740-199e7b27d2fc)

I cannot find the repo on GitHub, maybe there is new unblob that is being worked on that doesn't depend on `sasquatch` ?

I only found this repo : https://github.com/onekey-sec/sasquatch

EDIT : 
- `nixpkgs-review` result :  
```
1 package failed to build:
sasquatch-v4be

14 packages built:
binwalk binwalk.dist diffoscope diffoscope.dist diffoscope.man python310Packages.binwalk python310Packages.binwalk-full python310Packages.binwalk-full.dist python310Packages.binwalk.dist python311Packages.binwalk python311Packages.binwalk-full python311Packages.binwalk-full.dist python311Packages.binwalk.dist sasquatch

error: build log of '/nix/store/40nfx0yjl4q7965p05dkqgavd9xjbh7j-sasquatch-v4be-4.5.1-4.drv^*' is not available
error: build log of '/nix/store/bw99kzndaqc2r8bykzcjc34z91a964j0-sasquatch-v4be-4.5.1-4' is not available
```
