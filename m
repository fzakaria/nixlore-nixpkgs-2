From: "wetisobe" <wetisobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Fri, 05 Sep 2025 10:25:55 +0000
Message-ID: <132206.c3257864070@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-3257864070
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sund3RRR very nice porting! I still have some slight issue here (sorry 4 spamming this issue because it seems like noone mentioned this model yet): I'm on nixos with an infinitybook 14 gen 10. 
They actually have two fans in the back and when TCC is reporting the fans to be at exactly 20% they do not run. Instead I hear a repeating clicking noise. It's extremely slient but it is repeating from both fans and seems like they are spinning up for a millisecond and stopping again. It happens exactly at the temperature-threshold of the profile at which the fans should start up.
Then again after some time one fan seems to work normally, the other one keeps klicking.
Does anyone experience similar behaviour?

I cannot replicate the behaviour on tuxedo-os.
