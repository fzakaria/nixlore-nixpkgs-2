From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sat, 13 Nov 2021 13:47:39 +0000
Message-ID: <142153.c968071442@nixpkgs.nixlore.dev>
In-Reply-To: <142153@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#issuecomment-968071442
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @urbas i pinned falcon for hug. could you open an issue upstream asking them to update to falcon 3?

FYI, https://github.com/hugapi/hug/issues/894

In the meantime we marked `python3Packages.hug` in https://github.com/NixOS/nixpkgs/pull/145541 as broken. @thiagokokada provided a patch to fix the build if `python3Packages.hug` is needed.
