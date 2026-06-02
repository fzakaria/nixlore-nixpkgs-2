From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 02 Jun 2026 07:03:14 +0000
Message-ID: <230623.c4599590573@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-4599590573
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is way harder than I previously thought, the proper way forward would be to update everything to the latest version upstream, see if that fixes compilation issues (introduces new issues too possibly), then upgrade the agent as well to a version with journald support.

That's partially why I haven't been able to do it so far. It's not just a simple matter of running make; there were patches needed due to stricter compiler rules, handling Wazuhs approach to OSSec data and so on. I haven't had the free time to handle them all properly, so best of luck should you decide to procede.

IIRC I was able to update to a more recent version than what you based your work off so far, I'll have to check if I ended up pushing that work or if it's only on my laptop at the moment

If you don't want to take on the whole module, getting the latest version compiling would help as at the moment it takes me a long time to iterate; compile times are long and I don't have much spare RAM available so it's hard to do anything else while Im waiting for it to finish.

If you like, reach out to me on matrix if you have questions and I'll so my best to help in between things. I'm @TheRealGramdalf:matrix.org
