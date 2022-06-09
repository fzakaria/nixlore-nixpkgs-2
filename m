From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web does not build on master
Date: Thu, 09 Jun 2022 11:58:52 +0000
Message-ID: <176288.c1151031327@nixpkgs.nixlore.dev>
In-Reply-To: <176288@nixpkgs.nixlore.dev>
References: <176288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176288#issuecomment-1151031327
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jellyfin-web now builds on master, since the NPM update was reverted in https://github.com/NixOS/nixpkgs/pull/177002.

If upstream does not remove the dependency on the home directory, I think it might be best to open a new common issue instead of one for each affected package, so I'm closing this issue. Feel free to re-open if you feel otherwise.
