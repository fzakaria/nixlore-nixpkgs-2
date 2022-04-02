From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplus-outline-fonts is broken
Date: Sat, 02 Apr 2022 23:02:50 +0000
Message-ID: <166974.c1086738947@nixpkgs.nixlore.dev>
In-Reply-To: <166974@nixpkgs.nixlore.dev>
References: <166974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166974#issuecomment-1086738947
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah- unfortunate that this results in a misleading type error, rather than a notice that the package has been removed/replaced by one of the two options.

Changing from `mplus-outline-fonts` to `mplus-outline-fonts.githubRelease` worked for for me.
