From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Tue, 22 Mar 2022 15:02:16 +0000
Message-ID: <152113.c1075294054@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1075294054
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Audio is tricky for me. I seem to have either Resolve with working audo OR other applications with working audio. And I can't now tell how to choose which one: I had attributed it to changes in my NixOS config but I now suspect it is actually more random. The same settings give me different behavior from one reboot to the next.
> 
> Fun times!

This makes me think you've passed resolve through to ALSA, which is not capable of multiplexing
