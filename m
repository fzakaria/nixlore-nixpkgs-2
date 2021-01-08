From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Signal Desktop faulty version potentially causing data loss
Date: Fri, 08 Jan 2021 15:48:36 +0000
Message-ID: <108772.c756827562@nixpkgs.nixlore.dev>
In-Reply-To: <108772@nixpkgs.nixlore.dev>
References: <108772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108772#issuecomment-756827562
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just lost on two different NixOS machine my Signal Desktop history because of this faulty update...

Sorry to hear that. I recently lost my history too... It's really frustrating!

> I don't know, probably doesn't make sense for people to downgrade who are already upgraded but for others it dataloss

Yeah, unfortunately I don't think there's anything we can do about it (as downstream package maintainers).
AFAIK the source of the bug is still unknown, it doesn't seem to affect all users, and all releases have a limited lifetime ("expire" 90 days after the release, see my comment in `pkgs/applications/networking/instant-messengers/signal-desktop/default.nix`).

> I hate Signals way of dealing with long term conversations and history archival, it sucks - there are no proper ways of dealing with this. @moxie0

Thanks for saying that! This really bothered me too... I just didn't say anything because I was too angry to keep it nice enough.
(I raged a bit here https://social.primeos.dev/notice/A22N5eEVCDrkxyDmwy but after I realized that one cannot even import old backups I had to take a break.)
