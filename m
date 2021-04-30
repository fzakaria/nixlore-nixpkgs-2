From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 30 Apr 2021 19:52:00 +0000
Message-ID: <102547.c830344403@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-830344403
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mystfox you can tweak the values however you want. There's no universal value, since systems differ (greatly). That being said, a value of 32 is sane for most people. Still, you may experience crackling or no audio at all, which means it's time to increase the quant. I use 48 on my lowest-latency application, and that's pretty stable (on a low-end 2015 system).
So my advice is, play with the values until it feels right. I'll update the wiki to reflect this.
About Catia, I'm aware that it doesn't work even when called with `pw-jack catia`. Carla should work out of the box if you go to the "Patchbay" tab and check `Canvas > Show External` in the top toolbar.
