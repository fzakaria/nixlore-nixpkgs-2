From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Wed, 12 Jan 2022 06:36:57 +0000
Message-ID: <128262.c1010687436@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#issuecomment-1010687436
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that 1.0.3 is now available. I tried upgrading in the hope that whatever issue was causing the segfault would be resolved, but no such luck.

I did manage to simplify the method of getting to the same result as before by following https://github.com/NixOS/nixpkgs/pull/114162 and using `autoPatchelfHook` instead of patching manually. At this point I'm not sure what to try next to resolve the segfault issue. Any pointers (hehe) would be really appreciated.

@abhibansal530 have you given [this project](https://github.com/samm-git/aws-vpn-client) a try? It's been satisfactory for me in the meantime. Full disclosure, I'm actually not using AWS VPN at work anymore, so getting this working hasn't been a super high priority for me lately. If anyone is up for taking it over, feel free to.
