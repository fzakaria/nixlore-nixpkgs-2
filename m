From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Thu, 09 Jan 2025 12:27:35 +0000
Message-ID: <256270.c2580034742@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270#issuecomment-2580034742
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I hadn't noticed #358569 yet :facepalm:

I think it's not either-or: #358569 seems nice for projects that use `update-source-version`, but I still see value in the approach sketched out in this PR as well: I don't think we should tell people to 'manually' update SOURCE_DATE_EPOCH attributes in package definitions.
