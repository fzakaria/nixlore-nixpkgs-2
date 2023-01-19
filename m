From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Qt5 spring cleaning
Date: Thu, 19 Jan 2023 07:28:04 +0000
Message-ID: <210062.c1396547053@nixpkgs.nixlore.dev>
In-Reply-To: <210062@nixpkgs.nixlore.dev>
References: <210062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210062#issuecomment-1396547053
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seem to be wrong with SDK 11 as it throws at me errors about various system types and constants being not defined
```
/tmp/nix-build-kotatogram-desktop-1.4.9.drv-0/source/Telegram/lib_webrtc/webrtc/mac/webrtc_media_devices_mac.mm:25:41: error: use of undeclared identifier 'AudioObjectPropertyAddress'
auto AudioOutputDevicePropertyAddress = AudioObjectPropertyAddress{
                                        ^
```

```
 /tmp/nix-build-kotatogram-desktop-1.4.9.drv-0/source/Telegram/lib_webrtc/webrtc/mac/webrtc_media_devices_mac.mm:59:18: error: use of undeclared identifier 'kAudioDeviceUnknown'
        if (deviceId == kAudioDeviceUnknown) {
                        ^
```

Isn't it possible to choose to stay on old SDK for a package?
