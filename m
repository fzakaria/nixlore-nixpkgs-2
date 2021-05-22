From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 07:50:45 +0000
Message-ID: <102547.c846370600@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846370600
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm I also have troubles with Volume Up/Down/Mute keys on latest KDE Plasma (nixos-unstable 83d907fd760). Moreover, with pulseaudio I have an "audio" icon in the systray in KDE:

![image](https://user-images.githubusercontent.com/2164118/119218942-1655db00-bae3-11eb-9d60-0c7851128b02.png)

but it is not present with Pipewire... For now my only option to change volume is to run pavucontrol. Any idea how to solve that?

-- EDIT --
Also, some people report that running these commands can work to change the volume `pactl set-sink-volume @DEFAULT_SINK@ +10%`, however `pactl` is not installed because it comes from pulseaudio package... Is there a way to emulate these commands from pipewire?
