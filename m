From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Wed, 17 May 2023 12:46:31 +0000
Message-ID: <232414.c1551328717@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1551328717
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though maybe it's an overkill, if it's only expected to be such trivial renames and mostly for packages that fail themselves... in that case I'd expect it could be handled during `staging-next` stabilization (but not for 23.05 anyway).
