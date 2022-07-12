From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.39.122 -> 1.40.113
Date: Tue, 12 Jul 2022 21:19:08 +0000
Message-ID: <174372.c1182510261@nixpkgs.nixlore.dev>
In-Reply-To: <174372@nixpkgs.nixlore.dev>
References: <174372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174372#issuecomment-1182510261
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine.

Got some errors in the log, but doesn't appear to affect browsing:

```
libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
[1702623:1702623:0712/231742.357597:ERROR:CONSOLE(1)] "[Shields]: Can't request shields panel data for tabId: 2.  Error: No tab url specified", source: chrome-extension://mnojpmjdmbbfmejpflffifhffcmidifd/out/brave_extension_background.bundle.js (1)
[1702623:1702623:0712/231742.358482:ERROR:CONSOLE(1)] "[Shields]: Can't request shields panel data for tabId: 2.  Error: No tab url specified", source: chrome-extension://mnojpmjdmbbfmejpflffifhffcmidifd/out/brave_extension_background.bundle.js (1)
[1702623:1702623:0712/231742.358638:ERROR:CONSOLE(1)] "[Shields]: Can't request shields panel data for tabId: 2.  Error: No tab url specified", source: chrome-extension://mnojpmjdmbbfmejpflffifhffcmidifd/out/brave_extension_background.bundle.js (1)
[1702623:1702623:0712/231742.411327:ERROR:CONSOLE(1)] "[Shields]: Can't request shields panel data for tabId: 2.  Error: No tab url specified", source: chrome-extension://mnojpmjdmbbfmejpflffifhffcmidifd/out/brave_extension_background.bundle.js (1)
Fontconfig error: Cannot load default config file: No such file: (null)
[1702673:1702673:0712/231757.119424:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[1702673:1702673:0712/231817.010069:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
```

Edit: oh, that was for 1.39, let's test 1.40 now...

Less errors:


```
libva error: vaGetDriverNameByIndex() failed with unknown libva error, driver_name = (null)
Fontconfig error: Cannot load default config file: No such file: (null)
```

but also wasn't first time boot anymore, so that may be the difference as well.
