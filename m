From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Lomiri (Unity8) desktop environment
Date: Mon, 24 Apr 2023 09:02:14 +0000
Message-ID: <99090.c1519668827@nixpkgs.nixlore.dev>
In-Reply-To: <99090@nixpkgs.nixlore.dev>
References: <99090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99090#issuecomment-1519668827
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. There is an option for tap-to-click in lomiri-system-settings, but for me it doesn't work. Haven't looked into how that setting is hooked up to the input stuff. When I'm not using Lomiri on my test machine I'm using Miriway, where this is said to require a libinput configuration implementation in Mir: https://github.com/MirServer/mir/issues/2886. Unsure if this extends to Lomiri though.

Edit: Seeing the same problem on Debian's Lomiri port, so I assume this is just broken?
