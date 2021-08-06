From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Konsole's default profile is read-only
Date: Fri, 06 Aug 2021 15:54:53 +0000
Message-ID: <132715.c894354211@nixpkgs.nixlore.dev>
In-Reply-To: <132715@nixpkgs.nixlore.dev>
References: <132715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132715#issuecomment-894354211
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Default" is marked read-only and it should not be

I believe that "Default" should be read only as it is the template (however, I believe that the naming is bad)

I also went through other distros in VMs to see how they handle it. This is what was observed
- Debian distributions (debian 10 and kubuntu 20.10) both didnt have the "Default" profile listed (there was actually none listed)
- Arch, Fedora (with gnome) and tumbleweed all had a read-only "Default" profile.

Edit: I changed my opinion on this as there is no reason why a the *template* should be visible and you're correct, it likely shouldn't be marked as read-only.
