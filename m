From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Sat, 13 Mar 2021 03:12:39 +0000
Message-ID: <115123.c797856607@nixpkgs.nixlore.dev>
In-Reply-To: <115123@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#issuecomment-797856607
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That error is misleading. Maybe the following patch from unstable version of folks can fix it?
> 
> https://gitlab.gnome.org/GNOME/folks/-/commit/6d443480a137f6a6ff345b21bf3cb31066eefbcd

Thanks for looking into this! The patch fixed the failing persona tests for me.

I think the last issue is I get a timeout with the contacts stress test. It was mentioned in that same merge request. I tried increasing the timeout with this patch: https://src.fedoraproject.org/rpms/folks/blob/rawhide/f/folks-eds-test-timeout.patch, but that didn't fix it.
