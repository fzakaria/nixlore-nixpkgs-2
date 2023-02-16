From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustplayer: init at unstable-2022-12-29
Date: Thu, 16 Feb 2023 19:35:10 +0000
Message-ID: <204763.r1302154148@nixpkgs.nixlore.dev>
In-Reply-To: <204763@nixpkgs.nixlore.dev>
References: <204763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204763#pullrequestreview-1302154148
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden

##### Possible improvements
- pname should probably be all lowercase: "rustplayer"
- in `fetchFromGitHub`, `rev` should be after `owner` and `repo`
- A more grammatically correct description would be: "A local audio player and network m3u8 radio player using a terminal interface". The text should also be inside a pair of double quotes ("").
- meta.platforms is needed, not sure what it should be set to though, maybe `platforms.unix`?

##### Comments
