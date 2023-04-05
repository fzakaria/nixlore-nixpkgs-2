From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: allow buildAttrs and fetchAttrs to override inherited attrs
Date: Wed, 05 Apr 2023 06:30:01 +0000
Message-ID: <224765.c1496984595@nixpkgs.nixlore.dev>
In-Reply-To: <224765@nixpkgs.nixlore.dev>
References: <224765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224765#issuecomment-1496984595
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow us to not have to duplicate all the attrs with `build*` and `fetch*` like we have for the flags.
