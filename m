From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Wed, 04 Aug 2021 22:00:17 +0000
Message-ID: <132610.c893003148@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-893003148
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peppy While I understand wanting to control what client distributions are used in your multiplayer game, I feel like I'm very far from understanding the purpose of this tamper detection. Our distribution from this package might not match your hash, but it is very much legitimate and contains no cheats or player advantage modifications, you are free to audit the build process.

Does the fact you are making this issue not help remind you in any way how very silly this requirement is? No offence, but I think anybody capable of modifying the game for the sake of gaining an unfair advantage will have no problems deleting a few lines of code, so you aren't really protecting anything, and if you really think that this patch/bypass is some kind of divine secret bestowed upon my by the gods, then I advise you to stop drawing more attention to it.

The only thing you can gain by having it removed from here, is making it harder for legitimate honest players to play your game, and make sure more potential cheaters or hypothetically packagers which _don't_ care about maintaining legitimacy know how to bypass this in their own modified builds of it.

Like @oxalica said, we have other reasons to not be using your AppImages, though I actually would humor the idea of reproducing the build used in the original AppImage to match the hash instead of having this patch, but there are a number of reasons that may turn out to be impossible, and if so, I personally believe we should keep the patch.

I don't mean to be rude about this, I appreciate your work, your game, and your efforts to keep multiplayer fair, that is the whole reason this patch was even worth writing to begin with. I just don't think this specific form of protection is going to protect anything. Me and many others will continue to want to build from source and play online, having it removed from nixpkgs just means we will all need to copy paste an overlay instead, something that may be very annoying to a legitimate player, not so much to a cheater (though I would like to believe us NixOS folks are better than that)
