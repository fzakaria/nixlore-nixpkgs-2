From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable 4.2 fails to build with nixpkg version of lensfun 0.3.95
Date: Tue, 27 Dec 2022 16:28:54 +0000
Message-ID: <207610.c1366029071@nixpkgs.nixlore.dev>
In-Reply-To: <207610@nixpkgs.nixlore.dev>
References: <207610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207610#issuecomment-1366029071
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/207531 is incomplete, as it'll use the wrong version XML files, since the XML files in master are v2 and release 0.3.3 requires v1. 

I am going to create a git repo that pulls the tarball from the website and checks it into git, which will provide the correct version of the xml files

or

we can run the conversion script on the profiles, as is done in the flatpak: https://github.com/flathub/org.darktable.Darktable/blob/master/org.darktable.Darktable.json#L68
