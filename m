From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Sun, 13 Feb 2022 14:15:27 +0000
Message-ID: <157213.c1038147839@nixpkgs.nixlore.dev>
In-Reply-To: <157213@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#issuecomment-1038147839
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through your nur repo recently and I liked the bits about parsing the manifest for dependencies, and using propagatedBuildInputs with a custom builder function. I think that is the way to go, but I wouldn't want to tackle it alone. I also looked into pytest-home assistant-custom-component, which is the reason you wanted home-assistant to be importable. It would be nice to have and we should look into getting that to work, likely using `toPythonModule`.
