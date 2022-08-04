From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Thu, 04 Aug 2022 08:32:12 +0000
Message-ID: <183607.c1204938999@nixpkgs.nixlore.dev>
In-Reply-To: <183607@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#issuecomment-1204938999
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't experiece these issues and can launch it fine. All the icons are loaded properly.
![image](https://user-images.githubusercontent.com/39650930/182801545-8a6838cb-c28e-4fd8-b2dd-0367a150b674.png)

However, the GTK4 FileChooser cannot be launched from the application.

```
(czkawka_gui:211505): GLib-GIO-ERROR **: 10:31:14.641: Settings schema 'org.gtk.gtk4.Settings.FileChooser' is not installed
[1]    211505 trace trap (core dumped)  RUST_BACKTRACE=1 czkawka_gui
```
