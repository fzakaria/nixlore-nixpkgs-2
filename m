From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linphone: Looking for sounds at wrong location
Date: Sat, 04 Mar 2023 19:42:31 +0000
Message-ID: <219555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219555
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Linphone does not find the sourds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. See location in the settings and compare to actual location

![Screenshot from 2023-03-04 20-39-04](https://user-images.githubusercontent.com/91113/222925614-c1ad9a57-00d9-452a-b376-93c3f48c2170.png)

### Expected behavior
Working Sounds.

### Additional context
Also tested with version 5.0.8 from unstable channel.

```
[davidak@gaming:~]$ tree /nix/store/mabwsj3cl2cssapmpj3v2695d7l8q8mf-linphone-desktop-5.0.8/
/nix/store/mabwsj3cl2cssapmpj3v2695d7l8q8mf-linphone-desktop-5.0.8/
├── bin
│   └── linphone
├── lib
│   ├── libapp-plugin.so
│   └── mediastreamer
│       └── plugins
│           ├── libmsopenh264.so -> /nix/store/2wqdvlx1iv6530jid97cm6y09h2jhfmh-msopenh264-linphone-4.4.1/lib/mediastreamer/plugins/libmsopenh264.so
│           └── libmsqogl.so -> /nix/store/mlb676wn5ahnrz3p9a0jb218m712l07k-mediastreamer2-5.2.16/lib/mediastreamer/plugins/libmsqogl.so
└── share
    ├── applications
    │   └── linphone.desktop
    ├── belr
    │   └── grammars
    │       ├── cpim_grammar -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/belr/grammars/cpim_grammar
    │       ├── ics_grammar -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/belr/grammars/ics_grammar
    │       ├── identity_grammar -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/belr/grammars/identity_grammar
    │       ├── sdp_grammar -> /nix/store/yl60y32895wi78x35m45w848wp0fw018-belle-sip-5.2.23/share/belr/grammars/sdp_grammar
    │       └── vcard_grammar -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/belr/grammars/vcard_grammar
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── apps
    │               └── linphone.svg
    ├── linphone
    │   └── rootca.pem -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/linphone/rootca.pem
    └── sounds -> /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/sounds

14 directories, 12 files

[davidak@gaming:~]$ tree /nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/sounds
/nix/store/2lalgfk0lrxdkbxp7kp43g6d3zrhsf8n-liblinphone-5.2.17/share/sounds
└── linphone
    ├── dont_wait_too_long.mkv
    ├── hello16000.wav
    ├── hello8000.wav
    ├── incoming_chat.wav
    ├── ringback.wav
    ├── rings
    │   ├── four_hands_together.mkv
    │   ├── house_keeping.mkv
    │   ├── its_a_game.mkv
    │   ├── leaving_dreams.mkv
    │   ├── notes_of_the_optimistic.mkv
    │   ├── oldphone-mono.wav
    │   └── soft_as_snow.mkv
    ├── silence.mkv
    └── toy-mono.wav

2 directories, 14 files
```


### Notify maintainers

@jluttine

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219555
