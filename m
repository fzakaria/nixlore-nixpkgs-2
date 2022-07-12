From: "maxdeviant" <maxdeviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 12 Jul 2022 13:15:38 +0000
Message-ID: <179323.c1181747397@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1181747397
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to piece together what the different launcher versions are, but here's the relevant entries from https://launchermeta.mojang.com/v1/products/launcher/6f083b80d5e6fabbc4236f81d0d8f8a350c665a9/linux.json:

```json
  "launcher-core-ado": [
    {
      "availability": {
        "group": 6499,
        "progress": 100
      },
      "manifest": {
        "sha1": "775504f590a53c88f8636d796e0ebfaf42caf9db",
        "size": 30807,
        "url": "https://piston-meta.mojang.com/v1/packages/775504f590a53c88f8636d796e0ebfaf42caf9db/manifest.json"
      },
      "version": {
        "name": "2.3.280",
        "released": "2022-06-30T20:49:19+00:00"
      }
    }
  ],
  "launcher-core-v2": [
    {
      "availability": {
        "group": 4022,
        "progress": 100
      },
      "manifest": {
        "sha1": "688bc2598db8ce144841701ad2b0b11a1bf8035f",
        "size": 29102,
        "url": "https://launchermeta.mojang.com/v1/packages/688bc2598db8ce144841701ad2b0b11a1bf8035f/manifest.json"
      },
      "version": {
        "name": "2.2.12148",
        "released": "2022-03-24T03:13:44+00:00"
      }
    }
  ],
```

The version listed under `launcher-core-ado`, 2.3.280, is aligned with the most recent launcher version listed [on the Minecraft wiki](https://minecraft.fandom.com/wiki/Launcher_version_history):

![image](https://user-images.githubusercontent.com/1486634/178498622-6eff05a9-aebd-4ad0-bb3f-54f5e3c1b39f.png)
