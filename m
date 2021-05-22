From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 13:54:38 +0000
Message-ID: <102547.c846411755@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846411755
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol @iagocq Thank you soo much for these clarifications, it is really helpful! Everything (or nearly) is clear now, thanks a lot!

Concerning kmix, I had some annoying "bugs": when I was increasing the sound from the applet (scroll on the applet), the sound was played on the main internal card instead of in the bluetooth device. So I will use plasma-pa instead I think, I also find it clearer. Concerning, `pw-top`/`pw-mon`, it's only to get information right, I guess you can't change anything from there.

But whooo I'm a bit lost: pipewire merges both Jack and Pulseaudio entries together (so pulseaudio appears in jack)? I was thinking that jack & pulseaudio protocols were still handled in parallel, but firefox appears in `QJackctl`:
![image](https://user-images.githubusercontent.com/2164118/119228886-7cf3ec80-bb15-11eb-952b-0b4a10c9c6bb.png)
and pavucontrol (so pulseaudio protocol) also list them:
![image](https://user-images.githubusercontent.com/2164118/119228990-01df0600-bb16-11eb-9de2-7fc4472ddb45.png)

PS: and using pipewire to replace Jack is soooo much nicer... No need to use crazy scripts/modules to redirect pulseaudio to jack...
