From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap-unfree: init at 7.91
Date: Wed, 17 Feb 2021 13:21:46 +0000
Message-ID: <113381.c780551781@nixpkgs.nixlore.dev>
In-Reply-To: <113381@nixpkgs.nixlore.dev>
References: <113381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113381#issuecomment-780551781
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a pressing need to be on the very latest version of nmap?

No, i don't if we are only talking about the port scanning part (there are alternatives available). 7.80 was released end of summer 2019. With 7.91 around 40 improved were made to the NSE and a couple of hundreds new fingerprints added. This could be used as justification for 7.91.

> Personally I'd rather wait a little bit longer while the licensing situation is still unclear.

I don't. As you can see in nmap/nmap#2199, there is literally no progress for over a month now. The nmap developers stopped to interact with the concerned parties and the NSPL is still at 0.93 which contains parts that are questionable. It looks like that the licensing issue will just sit there.

`nmap-unfree` doesn't touch or depend on `nmap`, thus if the licencing issue is resolved we can removed it.
