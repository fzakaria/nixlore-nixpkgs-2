From: "Marco-Sulla" <Marco-Sulla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Mon, 22 Nov 2021 19:27:51 +0000
Message-ID: <146765.c975849301@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-975849301
X-GitHub-Login: Marco-Sulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what to say other than "works on my machine" :D

If you want I can try an alternative way to do `__reduce__`, using a `tuple` of items instead of a `dict` clone of `frozendict` as I do now. I can publish this code on my github repo, but I can't do an official release, because I'm not 100% sure this will fix something.
