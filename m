From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Mon, 07 Mar 2022 09:50:40 +0000
Message-ID: <163066.c1060404025@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1060404025
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
alexandra@thermidor ~> systemctl --user status wireplumber
● wireplumber.service - Multimedia Service Session Manager
     Loaded: loaded (/etc/systemd/user/wireplumber.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/dvv4r5whxfhcgw4bg6qaw2w92qf938qc-user-units/wireplumber.service.d
             └─overrides.conf
     Active: active (running) since Mon 2022-03-07 10:49:19 CET; 10s ago
   Main PID: 2723 (wireplumber)
      Tasks: 5 (limit: 19015)
     Memory: 15.2M
        CPU: 98ms
     CGroup: /user.slice/user-1001.slice/user@1001.service/session.slice/wireplumber.service
             └─2723 /nix/store/8a0bakgzc5wdkvf0yjv0vnvv1bydzvsp-wireplumber-0.4.8/bin/wireplumber

Mar 07 10:49:19 thermidor systemd[1935]: Started Multimedia Service Session Manager.
Mar 07 10:49:19 thermidor wireplumber[2723]: Failed to set scheduler settings: Operation not permitted
Mar 07 10:49:22 thermidor wireplumber[2723]: The decibel volume range for element 'PCM' (-6400 dB - -100 dB) has negative maximum. Disabling the decibel range.
Mar 07 10:49:22 thermidor wireplumber[2723]: The decibel volume range for element 'PCM' (-6400 dB - -100 dB) has negative maximum. Disabling the decibel range.
Mar 07 10:49:22 thermidor wireplumber[2723]: The decibel volume range for element 'PCM' (-6400 dB - -100 dB) has negative maximum. Disabling the decibel range.
Mar 07 10:49:22 thermidor wireplumber[2723]: The decibel volume range for element 'PCM' (-6400 dB - -100 dB) has negative maximum. Disabling the decibel range.
Mar 07 10:49:22 thermidor wireplumber[2723]: The decibel volume range for element 'PCM' (-6400 dB - -100 dB) has negative maximum. Disabling the decibel range.
```
By the way, if you want to, we can continue this on Matrix (I'm @alxanyae:matrix.org there).
