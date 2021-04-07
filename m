From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE audio control tray icon is gone when using pipewire
Date: Wed, 07 Apr 2021 12:20:55 +0000
Message-ID: <117966.c814869384@nixpkgs.nixlore.dev>
In-Reply-To: <117966@nixpkgs.nixlore.dev>
References: <117966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117966#issuecomment-814869384
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@floyza 
After adding `kmix` and `plasma-pa` into `environment.systemPacakges`, and a reboot. The tray icon appears in a wired state.
There are two forever-muted icon shown.
- One prompts the original "Audio Volume" window, but shows `no output or input devices found`. Though the audio plays well.
![image](https://user-images.githubusercontent.com/14816024/113864449-7ddaf400-97dd-11eb-9a6c-8c239ef6f34a.png)
- Another prompts a small window shows several volume slider. The "Master" has no effect, but per-application control works.
  (Another strange thing. When opening this window, any shortcut of KDE doesn't work anymore, including my screenshot key and `alt-tab`)
![image](https://user-images.githubusercontent.com/14816024/113864630-b549a080-97dd-11eb-9c4f-26f89a793034.png)
- Pressing any media key including toggle mute, increase and decrease volume keys, always shows a "Audio Muted" tip.
