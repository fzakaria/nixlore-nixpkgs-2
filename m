From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Link X1 6th gen to the README (#69)
Date: Sat, 20 Jun 2020 11:11:44 +0000
Message-ID: <91160.patch.56b7d7254f6a@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/56b7d7254f6acb00112f25f9c38a2ff02f1f46c2
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.org | 57 +++++++++++++++++++++++++++---------------------------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/README.org b/README.org
index 435241c63af6..ce0dcb0b4886 100644
--- a/README.org
+++ b/README.org
@@ -15,31 +15,32 @@ should look like:
 
 ** Profiles
 
-|---------------------------+--------------------------------------------|
-| Model                     | Path                                       |
-|---------------------------+--------------------------------------------|
-| [[file:acer/aspire/4810t][Acer Aspire 4810T]]         | ~<nixos-hardware/acer/aspire/4810t>~       |
-| Airis N990                | ~<nixos-hardware/airis/n990>~              |
-| Apple MacBook Air 4,X     | ~<nixos-hardware/apple/macbook-air/4>~     |
-| Apple MacBook Air 6,X     | ~<nixos-hardware/apple/macbook-air/6>~     |
-| [[file:apple/macbook-pro/10-1][Apple MacBook Pro 10,1]]    | ~<nixos-hardware/apple/macbook-pro/10-1>~  |
-| Apple MacBook Pro 12,1    | ~<nixos-hardware/apple/macbook-pro/12-1>~  |
-| [[file:dell/xps/15-9550][Dell XPS 15 9550]]          | ~<nixos-hardware/dell/xps/15-9550>~        |
-| [[file:inversepath/usbarmory][Inverse Path USB armory]]   | ~<nixos-hardware/inversepath/usbarmory>~   |
-| Lenovo IdeaPad Z510       | ~<nixos-hardware/lenovo/ideapad/z510>~     |
-| Lenovo ThinkPad T410      | ~<nixos-hardware/lenovo/thinkpad/t410>~    |
-| Lenovo ThinkPad T440p     | ~<nixos-hardware/lenovo/thinkpad/t440p>~   |
-| Lenovo ThinkPad T460s     | ~<nixos-hardware/lenovo/thinkpad/t460s>~   |
-| Lenovo ThinkPad X140e     | ~<nixos-hardware/lenovo/thinkpad/x140e>~   |
-| Lenovo ThinkPad X220      | ~<nixos-hardware/lenovo/thinkpad/x220>~    |
-| Lenovo ThinkPad X230      | ~<nixos-hardware/lenovo/thinkpad/x230>~    |
-| Lenovo ThinkPad X250      | ~<nixos-hardware/lenovo/thinkpad/x250>~    |
-| Lenovo ThinkPad X270      | ~<nixos-hardware/lenovo/thinkpad/x270>~    |
-| [[file:microsoft/surface-pro/3][Microsoft Surface Pro 3]]   | ~<nixos-hardware/microsoft/surface-pro/3>~ |
-| PC Engines APU            | ~<nixos-hardware/pcengines/apu>~           |
-| [[file:raspberry-pi/2][Raspberry Pi 2]]            | ~<nixos-hardware/raspberry-pi/2>~          |
-| [[file:samsung/np900x3c][Samsung Series 9 NP900X3C]] | ~<nixos-hardware/samsung/np900x3c>~        |
-| [[file:purism/librem/13v3][Purism Librem 13v3]] | ~<nixos-hardware/purism/librem/13v3>~ |
-| Supermicro A1SRi-2758F    | ~<nixos-hardware/supermicro/a1sri-2758f>~  |
-| Supermicro X10SLL-F       | ~<nixos-hardware/supermicro/x10sll-f>~     |
-|---------------------------+--------------------------------------------|
+|-----------------------------+-----------------------------------------------|
+| Model                       | Path                                          |
+|-----------------------------+-----------------------------------------------|
+| [[file:acer/aspire/4810t][Acer Aspire 4810T]]           | ~<nixos-hardware/acer/aspire/4810t>~          |
+| Airis N990                  | ~<nixos-hardware/airis/n990>~                 |
+| Apple MacBook Air 4,X       | ~<nixos-hardware/apple/macbook-air/4>~        |
+| Apple MacBook Air 6,X       | ~<nixos-hardware/apple/macbook-air/6>~        |
+| [[file:apple/macbook-pro/10-1][Apple MacBook Pro 10,1]]      | ~<nixos-hardware/apple/macbook-pro/10-1>~     |
+| Apple MacBook Pro 12,1      | ~<nixos-hardware/apple/macbook-pro/12-1>~     |
+| [[file:dell/xps/15-9550][Dell XPS 15 9550]]            | ~<nixos-hardware/dell/xps/15-9550>~           |
+| [[file:inversepath/usbarmory][Inverse Path USB armory]]     | ~<nixos-hardware/inversepath/usbarmory>~      |
+| Lenovo IdeaPad Z510         | ~<nixos-hardware/lenovo/ideapad/z510>~        |
+| Lenovo ThinkPad T410        | ~<nixos-hardware/lenovo/thinkpad/t410>~       |
+| Lenovo ThinkPad T440p       | ~<nixos-hardware/lenovo/thinkpad/t440p>~      |
+| Lenovo ThinkPad T460s       | ~<nixos-hardware/lenovo/thinkpad/t460s>~      |
+| Lenovo ThinkPad X140e       | ~<nixos-hardware/lenovo/thinkpad/x140e>~      |
+| Lenovo ThinkPad X220        | ~<nixos-hardware/lenovo/thinkpad/x220>~       |
+| Lenovo ThinkPad X230        | ~<nixos-hardware/lenovo/thinkpad/x230>~       |
+| Lenovo ThinkPad X250        | ~<nixos-hardware/lenovo/thinkpad/x250>~       |
+| Lenovo ThinkPad X270        | ~<nixos-hardware/lenovo/thinkpad/x270>~       |
+| [[file:lenovo/thinkpad/x1/6th-gen][Lenovo ThinkPad X1 6th gen.]] | ~<nixos-hardware/lenovo/thinkpad/x1/6th-gen>~ |
+| [[file:microsoft/surface-pro/3][Microsoft Surface Pro 3]]     | ~<nixos-hardware/microsoft/surface-pro/3>~    |
+| PC Engines APU              | ~<nixos-hardware/pcengines/apu>~              |
+| [[file:raspberry-pi/2][Raspberry Pi 2]]              | ~<nixos-hardware/raspberry-pi/2>~             |
+| [[file:samsung/np900x3c][Samsung Series 9 NP900X3C]]   | ~<nixos-hardware/samsung/np900x3c>~           |
+| [[file:purism/librem/13v3][Purism Librem 13v3]]          | ~<nixos-hardware/purism/librem/13v3>~         |
+| Supermicro A1SRi-2758F      | ~<nixos-hardware/supermicro/a1sri-2758f>~     |
+| Supermicro X10SLL-F         | ~<nixos-hardware/supermicro/x10sll-f>~        |
+|-----------------------------+-----------------------------------------------|
