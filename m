From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Fri, 07 Jan 2022 10:31:40 +0000
Message-ID: <153247.c1007303323@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1007303323
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I heard back from the Vivaldi team and they thankfully provided me the correct URL we should be using for the 97.x version of vivaldi-ffmpeg-codecs with Vivaldi 5.0 so I've updated the PR to reflect this new URL and now this change should be a lot less controversial! :)

**EDIT:** I removed the 'find' reference from the unpackPhase too - I suspect this was leftover from debugging by someone at some point but I don't believe it serves any real purpose at this point.
