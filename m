From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Sat, 10 Apr 2021 17:41:10 +0000
Message-ID: <104205.c817176726@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205#issuecomment-817176726
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream indicated that the failure to tag a new `curaBinaryData` release with updated firmware was in error, and they've retroactively created a tag at the correct position; revising the version-bump part of this PR to include the previously-missing components (which will enable support for the new 1.75mm toolhead).
