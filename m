From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Thu, 13 Apr 2023 03:08:19 +0000
Message-ID: <224090.c1506267457@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1506267457
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that breakdown, it's very clear.

I think the easiest thing to do at this point is to incorporate the artifact and patching changes into my branch, and then update the wrappers accordingly. I've already done a lot of the modularisation required to pull out Android and the FHS components.

As for Android, I've been meaning to look into it, but figured that was out of scope for the time being. I think the current Android solution is inappropriate - to my understanding, most of the added libraries are there for the functioning of the Android SDK, but this is beyond the scope of Flutter. It makes more sense to have another derivation to patch or wrap the SDK, as is done in [android-nixpkgs](https://github.com/tadfisher/android-nixpkgs).
