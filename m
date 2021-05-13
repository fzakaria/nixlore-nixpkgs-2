From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 11:06:14 +0000
Message-ID: <122806.c840486277@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-840486277
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit torn on the issue. I feel like if this is a only a temporary fix it would be okay to do it via the yaml file (I mean there won‘t be any new platforms added before branch off, will they?) And if this is not temporary we should also do it via the yaml file but need to change hackage2nix a bit.

Introducing this solution will introduce an inconsistent split. Between some platform being configured via yaml and some via nix.
