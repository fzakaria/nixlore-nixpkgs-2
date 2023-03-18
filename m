From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 18 Mar 2023 21:30:14 +0000
Message-ID: <160923.c1474999298@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1474999298
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chenlijun99 interesting, I haven't had any issues with opening files, but actually when opening directories, if dolphin is already open, but I use `xdg-open` to open a new folder that isn't already open in the existing dolphin, it'll instead open a completely new instance of dolphin instead of opening it in my existing dolphin window. I'd assume this is a dolphin bug, but I can't seem to find it online anywhere. Wanted to mention this in case anyone else had this same issue and had a fix.
