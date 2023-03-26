From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Sun, 26 Mar 2023 16:58:52 +0000
Message-ID: <207641.c1484157544@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1484157544
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried the last thing I could think of, which was going back in time and try to bisect the problem.
Because I had to use Bottles without `steam-run` in order to test (which wasn't the Bottles that existed before), it was a mess to attempt...

Anyway, I tried going back to 2022-12-25 (where you said about the workaround), and then even further, 2022-11-25. Oblivion's music didn't work anyway.

On [2023-01-03](https://github.com/NixOS/nixpkgs/pull/207687#issuecomment-1369412132), you (@L911P) said:
> I reinstalled nixos, and this doesn't seem to work anymore...

Did you remember changing anything of importance?
