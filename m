From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Thu, 07 Apr 2022 16:58:51 +0000
Message-ID: <147786.c1091984300@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1091984300
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured it out. From some tests I ran on my arch installation, it seems that power-profiles-daemon is required to make profile settings persistent.

I'm kinda new to Nix, so I'm not sure exactly how to go about it, but when I have time I'm going to attempt to add power-profiles-daemon as a runtime dependency for this package, and I'll see if that fixes things.
