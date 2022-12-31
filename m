From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privacyidea: 3.7.4 -> 3.8
Date: Sat, 31 Dec 2022 09:53:45 +0000
Message-ID: <208289.c1368193350@nixpkgs.nixlore.dev>
In-Reply-To: <208289@nixpkgs.nixlore.dev>
References: <208289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208289#issuecomment-1368193350
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for checking (even though that's not what I wanted to hear :sweat_smile: )!

Will investigate (and possibly file a bug upstream) soonish.
Btw, I worked around this by running `delete sequence customuserattribute_seq` and restarted the service. No guarantees though that this is the correct solution for that, you should make a backup before and check carefully if everything works fine for you.
