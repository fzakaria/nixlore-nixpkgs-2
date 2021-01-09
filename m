From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 14:03:24 +0000
Message-ID: <108746.c757221922@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757221922
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy great to see that it is an actual reproducible bug and not just some fuckup on my system.

i noticed it while testing a PR, so i was not on a channel. in boot it said systemd 247

i also have a admgpu

now i'm back on stable since i need a stable system. 

@turboMaCk you can see the current running version with `systemctl --version`

when no one else on unstable runs into this since it's fixed, the issue can be closed
