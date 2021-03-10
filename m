From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.sr.hut archive hashes have changed
Date: Wed, 10 Mar 2021 20:16:20 +0000
Message-ID: <115397.c796027275@nixpkgs.nixlore.dev>
In-Reply-To: <115397@nixpkgs.nixlore.dev>
References: <115397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115397#issuecomment-796027275
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is supposed to be a one-time change 

the point is: with fetchzip, we don't have to trust this pinky promise (I mean, I'm sure that they intend to keep it, but it could break unwillingly). That's exactly why fetchzip exists in the first place.

So 👎 on fixes keeping fetchurl.
