From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyunifiprotect: Enable more tests
Date: Sun, 28 Aug 2022 21:40:30 +0000
Message-ID: <183939.c1229559779@nixpkgs.nixlore.dev>
In-Reply-To: <183939@nixpkgs.nixlore.dev>
References: <183939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183939#issuecomment-1229559779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we not fix the build more simply by having home-assistant override the `pydantic` dependency in its local package overrides to set it back to 1.9.0? This might require ongoing maintenance if pydantic is updated for subsequent versions without fixing the bug, but reverting it to 1.9.0 in the local package overrides is really easy and would unblock it for now.

I am leaving this to the home-assistant people how to handle this but since pythonPackages can only have one version we are doing to stick with this for now.
