From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 16:34:34 +0000
Message-ID: <128021.c867787322@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867787322
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comments on the linked issue (https://github.com/ValveSoftware/Dota-2/issues/1950) are unrelated to the actual issue of the original author I think. Regardless dota 2 is complaining about not finding libcairo on nixos as well (from my logs above):
```
RecordSteamInterfaceCreation (PID 654678): SteamInput001 / 
 failed to dlopen "/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so" error=/mnt/henning/SteamLibrary/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/libcairo.so: cannot open shared object file: No such file or directory
```

I tried steam from #126435 which didn't resolve the issue.
On vulkan I got a ton of fossilize warnings, but on opengl nothing changed.
