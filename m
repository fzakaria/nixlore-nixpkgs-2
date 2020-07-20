From: "Mesabloo" <Mesabloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio USB adapter does not work with pulseaudio
Date: Mon, 20 Jul 2020 16:52:31 +0000
Message-ID: <93335.c661182613@nixpkgs.nixlore.dev>
In-Reply-To: <93335@nixpkgs.nixlore.dev>
References: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335#issuecomment-661182613
X-GitHub-Login: Mesabloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up doing a clean install of two NixOS.
One for my main computer, and one for my other computer.

I tried creating new users (instead of the basic `mesabloo` one I always create) and the audio worked correctly through the USB adapter on the first installation (the other computer).
The second installation is done (need to reinstall my entire working environment) and the audio also seems to work flawlessly through the USB adapter.

I'm wondering whether I had some file in my home folder that caused pulseaudio to not work correctly or something, but I absolutely have no clue at this point.
I'll reinstall my working environment, switch back to my old account name (praying for it not to be cursed) and see if it still works. If yes, I will close this issue as the problem is not happening anymore. However I don't know why it was happening in the first place.
