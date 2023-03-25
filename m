From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 3.0.18 -> 3.0.21
Date: Sat, 25 Mar 2023 14:14:30 +0000
Message-ID: <221297.c1483835029@nixpkgs.nixlore.dev>
In-Reply-To: <221297@nixpkgs.nixlore.dev>
References: <221297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221297#issuecomment-1483835029
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi guys! Does the app GUI work with this package? I am testing the previous version and I can only use the CLI 🙏

Unfortunately this is still CLI only indeed. GUI would probably need more work as AFAIK it consist of two programs the launcher in go without cmake and the actual GUI in c++ with cmake. I don't have a need for the GUI so I am not super interested in doing this TBH.
