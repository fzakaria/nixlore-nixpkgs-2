From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Mon, 20 Mar 2023 18:02:56 +0000
Message-ID: <194594.c1476700146@nixpkgs.nixlore.dev>
In-Reply-To: <194594@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#issuecomment-1476700146
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this broke fonts in KDE for me.

Firefox:
![image](https://user-images.githubusercontent.com/68368/226427244-1b21b0af-5276-4ac9-aca6-9a25cb49b7a4.png)

Konsole:
![image](https://user-images.githubusercontent.com/68368/226427287-70b0195a-1306-45e5-a598-5fce1b1fb6c0.png)

I had to set `hardware.video.hidpi.enable = false;` to recover the proper rendering.
