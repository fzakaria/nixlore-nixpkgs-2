From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Sun, 23 Jan 2022 15:52:26 +0000
Message-ID: <142034.c1019512568@nixpkgs.nixlore.dev>
In-Reply-To: <142034@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#issuecomment-1019512568
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on wayland/sway so it's possible something is wonky. Yup:
```
Decoding audio data.../nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/replacement_assets.txt: Warning:  No such file or directory
Done.
Reading solarsystem specifications...solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 6:atmosphere_brightness: 0.5
solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 8:atmosphere_brightness: 0.5
solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 10:atmosphere_brightness: 0.5
solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 12:atmosphere_brightness: 0.5
solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 14:atmosphere_brightness: 1.0
solar system asset file /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt:ignoring line 16:atmosphere_brightness: 1.0
/nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt: expected 6 atmosphere brightnesses, but only found 0.
/nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt: planet texture ../../textures/planet-texture4- is type earthlike but has no normalmap
/nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt: planet texture ../../textures/planet-texture4- is type earthlike but has no normalmap
snis_client: solarsystem asset spec /nix/store/dc67w77m3wcyyriq9mrp62i8gmvlasc7-snis_launcher-unstable-2021-10-17/share/snis/solarsystems/default/assets.txt: 7 errors, 2 warnings.
done
Reading starbase model specifications...done
Could not create window: Could not get EGL display
```
This shouldn't be a blocker because it's probably due to my setup (though I'd love to figure it out, i get a similar error with Alacritty).
