From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Mon, 10 Aug 2020 16:14:49 +0000
Message-ID: <94329.c671449712@nixpkgs.nixlore.dev>
In-Reply-To: <94329@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#issuecomment-671449712
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all of those suggestions added, the app fails to open the file picker:
```
(Ryujinx:32583): GLib-GIO-ERROR **: 18:04:21.525: No GSettings schemas are installed on the system
zsh: abort (core dumped)  ./result/bin/Ryujinx
```

Not using `dontWrapGApps` seems to fix this, so I've kept that as is.
