From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Tue, 25 May 2021 06:31:51 +0000
Message-ID: <124333.c847581561@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-847581561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exporting as JPEG fails with:
```
Traceback (most recent call last):
  File "raster_output_jpg.py", line 23, in <module>
    JpegOutput().run()
  File "/nix/store/gqxcnl2k0v4bm0f0pbyr8a6nx2zv44bf-inkscape-1.1/share/inkscape/extensions/inkex/base.py", line 130, in run
    self.load_raw()
  File "/nix/store/gqxcnl2k0v4bm0f0pbyr8a6nx2zv44bf-inkscape-1.1/share/inkscape/extensions/inkex/base.py", line 143, in load_raw
    document = self.load(self.file_io)
  File "/nix/store/gqxcnl2k0v4bm0f0pbyr8a6nx2zv44bf-inkscape-1.1/share/inkscape/extensions/inkex/extensions.py", line 73, in load
    from PIL import Image
ModuleNotFoundError: No module named 'PIL'
```
