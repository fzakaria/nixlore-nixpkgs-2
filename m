From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Tue, 17 Nov 2020 13:42:50 +0000
Message-ID: <100799.c728935064@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-728935064
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of the measures in the hardened profile were never intended for normal deployments, especially not for desktop or development machines.  If a measure improves security "for free" then it should be on by default, the hardened profile was intended for those things were there are real trade-offs.  I had in mind that potential users would carefully consider each measure for their particular deployment scenario and tune the toggles accordingly.  Simply including the profile wholesale without modification will break many useful things and trash performance, so you shouldn't use it unless that degree of feature and performance degradation is actually worth it (not the case for most users, I reckon).
