From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Mon, 15 May 2023 13:30:44 +0000
Message-ID: <230927.c1547865665@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1547865665
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here are the logs:
[logs-ryujinx-nixpkgs.txt](https://github.com/NixOS/nixpkgs/files/11478228/logs-ryujinx-nixpkgs.txt)
[logs-ryujinx-source.txt](https://github.com/NixOS/nixpkgs/files/11478230/logs-ryujinx-source.txt)

Unfortunately, I can't notice any significant difference.

What I did notice, though:
If I launch Ryujinx from one place, set the gamepad I want to use, then launch the other Ryujinx, it forgets the gamepad I want to use and I have to set it again (the mapping is remembered, only "which controller" is forgotten). Which is weird, since they have the same ID.
That's why in both logs you can see `GUI.WindowThread Hid Remap: No matching controllers found`, because after I launched the game, I went to Ryujinx's settings to set the gamepad.
