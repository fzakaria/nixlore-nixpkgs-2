From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 26 Jan 2021 20:32:17 +0000
Message-ID: <108598.c767809899@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-767809899
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@danieldk any special trick to use protontricks? Do I just need to set `export STEAM_DIR=~/.var/app/com.valvesoftware.Steam/.local/share/Steam`?~~

EDIT: it's:

```
flatpak install flathub com.valvesoftware.Steam.Utility.protontricks
echo "alias protontricks-flat='flatpak run --command=protontricks com.valvesoftware.Steam'" >> ~/.bashrc
```
