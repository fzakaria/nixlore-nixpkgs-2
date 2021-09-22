From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal-3.8.9.3 depends on broken python2.7-Pillow-6.2.2
Date: Wed, 22 Sep 2021 07:24:23 +0000
Message-ID: <124590.c924658647@nixpkgs.nixlore.dev>
In-Reply-To: <124590@nixpkgs.nixlore.dev>
References: <124590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124590#issuecomment-924658647
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, displaycal is python2
depends on wxPython 3, which is python2. later versions support python3
depends on python27Packages.pyopengl (update available). later versions support python3
depends on pillow 6 (pillow 7 dropped python2 support), no update available for 6. later versions support python3

so **they** have to update their codebase to support python 3 and later versions of pillow

we can't do much here. we could help them with the migration, but the project looks pretty dead. got no reply to my e-mail to the developer yet

we can leave it at this and wait for upstream. at some point we might have to remove the package. that would make linux unusable for professionals working on visual work. someone could make a fork...
