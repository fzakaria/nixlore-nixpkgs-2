From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Thu, 08 Sep 2022 00:12:51 +0000
Message-ID: <190219.c1240042061@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1240042061
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I'm not as confident as I'd like to be that the `pkg_name` and `pkg_version` extracted from filenames inside the nuget cache are always correct. Feedback on that point would be appreciated -- will want to use XMLStarlet to extract that data if the filenames aren't always reliable (as they seem to be in the limited test cases I've evaluated).
