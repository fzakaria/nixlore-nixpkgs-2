From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Mon, 20 Feb 2023 19:24:45 +0000
Message-ID: <158947.c1437455910@nixpkgs.nixlore.dev>
In-Reply-To: <158947@nixpkgs.nixlore.dev>
References: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1437455910
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with GitKraken:
```
# gitkraken --enable-features=UseOzonePlatform --ozone-platform=wayland
[3984:0220/192307.792110:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[3984:0220/192307.792724:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
LaunchProcess: failed to execvp:
xdg-settings
[3947:0220/192307.867322:ERROR:cursor_loader.cc(116)] Failed to load a platform cursor of type kNull
```

Is there any workaround to this?
