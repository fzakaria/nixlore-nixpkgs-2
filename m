From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlights: init at 2023.11
Date: Thu, 10 Aug 2023 01:08:49 +0000
Message-ID: <247444.c1672386457@nixpkgs.nixlore.dev>
In-Reply-To: <247444@nixpkgs.nixlore.dev>
References: <247444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247444#issuecomment-1672386457
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would update this to 2023.12 which is the latest (released after this PR) however there's an upstream issue where while the tag/release name in github is equal to the version in the package, the actual build name has not been updated to reflect what the version actually is so you get a situation where the version is 2023.12 which matches the tag, however the build name for the download isn't updated and is still 2023.11.
