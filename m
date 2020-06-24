From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Allow setting the transient hostname via DHCP
Date: Wed, 24 Jun 2020 15:26:42 +0000
Message-ID: <91232.c648890971@nixpkgs.nixlore.dev>
In-Reply-To: <91232@nixpkgs.nixlore.dev>
References: <91232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91232#issuecomment-648890971
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed up the switch to staging, sorry for the automated review requrests, etc.

@flokli I don't need this change and only created the PR because no one else volunteered in #74847 and since I already proposed a few possible solutions. As I'm already busy enough with other stuff, I unfortunately won't have time (i.e. enough priority) for the second two items:
> - be added to the release notes
> - be added to the tests (running hostnamectl set-hostname --transient foobar on a host with a config allowing it, and one ensuring it fails on another)

But tbh: IMO these are indeed nice to have but also optional as I'd consider this a bug fix and not a new feature etc. If someone has time for the necessary changes: Feel free to re-use my commit.
