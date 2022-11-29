From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Tue, 29 Nov 2022 01:50:37 +0000
Message-ID: <189542.c1329970248@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1329970248
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is building for me, but running fails.
```
Traceback (most recent call last):
  File "/nix/store/s9irp4sl0jw8plhf2x1x276qzhhnh7wj-gradience-0.3.2/lib/python3.10/site-packages/gradience/main.py", line 101, in do_activate
    self.win = GradienceMainWindow(
  File "/nix/store/s9irp4sl0jw8plhf2x1x276qzhhnh7wj-gradience-0.3.2/lib/python3.10/site-packages/gradience/ui/window.py", line 72, in __init__
    self.get_default_wallpaper()
  File "/nix/store/s9irp4sl0jw8plhf2x1x276qzhhnh7wj-gradience-0.3.2/lib/python3.10/site-packages/gradience/ui/window.py", line 90, in get_default_wallpaper
    self.monet_file_chooser_button.set_label(image_basename)
TypeError: Argument 1 does not allow None as a value
```
