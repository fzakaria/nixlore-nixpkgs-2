From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: disable checks when cross-compiling
Date: Mon, 23 Jan 2023 02:28:38 +0000
Message-ID: <212200.c1399705289@nixpkgs.nixlore.dev>
In-Reply-To: <212200@nixpkgs.nixlore.dev>
References: <212200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212200#issuecomment-1399705289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that's linked against should be in `checkInputs`, right? But putting it there doesn't seem to make a difference.
