From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New hook: sphinxHook to build documentation into different formats/outputs
Date: Sun, 12 Dec 2021 23:51:53 +0000
Message-ID: <136100.c991996057@nixpkgs.nixlore.dev>
In-Reply-To: <136100@nixpkgs.nixlore.dev>
References: <136100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136100#issuecomment-991996057
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to significantly reduce scope of the project, and now I build just html. It simplified both interface and implementation.
I also implemented suggestion of per-python versions of this hook.

@Mic92 @FRidh Please review again.

Not sure whether change to beautifulsoup4 actually belongs to this pull request, but I wanted to show that it actually works.
Current version installs documentation into `$out/share/doc/$name/html/index.html`. I am open to suggestions about better layout sheme.
