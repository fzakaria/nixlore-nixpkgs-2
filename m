From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jetbrains update script fixes
Date: Fri, 22 Apr 2022 12:34:37 +0000
Message-ID: <167862.c1106470029@nixpkgs.nixlore.dev>
In-Reply-To: <167862@nixpkgs.nixlore.dev>
References: <167862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167862#issuecomment-1106470029
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the script a little bit. The build number needs to be saved to be able to compare EAP builds, so switched the entire version comparison to build numbers and made the version to be more human-readable as was suggested.
