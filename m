From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ALVR
Date: Fri, 29 Dec 2023 18:45:49 +0000
Message-ID: <238102.c1872272814@nixpkgs.nixlore.dev>
In-Reply-To: <238102@nixpkgs.nixlore.dev>
References: <238102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238102#issuecomment-1872272814
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GHOSCHT Hey did you download the[ audio setup script](https://github.com/alvr-org/ALVR-Distrobox-Linux-Guide/blob/main/audio-setup.sh)? The script is what I'm using to setup the virtual channels that ALVR streams to the headset. Looking at your nix config, it looks pretty much the same as my setup in regards of [pipewire's setup](https://github.com/NovaViper/NixConfig/blob/main/hosts/common/optional/desktop/pipewire.nix). I also have [these lines in my ALVR config](https://github.com/NovaViper/NixConfig/blob/1968b5494e442f05148c53390c516c2551ce0f9b/home/novaviper/dots/alvr/session.json#L1012-L1013), which when I setup ALVR when I switched to the packaged version from the nightly appimage I had, I made ALVR reset my settings and went through the setup wizard.
