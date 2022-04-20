From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains update script fixes
Date: Wed, 20 Apr 2022 17:41:51 +0000
Message-ID: <167862.c1104232682@nixpkgs.nixlore.dev>
In-Reply-To: <167862@nixpkgs.nixlore.dev>
References: <167862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167862#issuecomment-1104232682
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lack of details in my previous message.

This is fine but I would expect the version number to be `2022.1 Beta` rather than `221.5080.93`. That way it is more understandable and has some correlation to the release version.

`version_or_build_number` is only needed in:
```
download_url = product["url-template"].format(version=version_or_build_number, versionMajorMinor=version_number)
```
and shouldn't be used elsewhere.

What do you think?
