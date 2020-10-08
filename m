From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFlagsArray concatenated into single string for buildGoModule
Date: Thu, 08 Oct 2020 20:44:04 +0000
Message-ID: <99200.c705813046@nixpkgs.nixlore.dev>
In-Reply-To: <99200@nixpkgs.nixlore.dev>
References: <99200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99200#issuecomment-705813046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea that's an awful behavior. That's at least documented ever since https://github.com/NixOS/nixpkgs/pull/97856 but you are right, it's annoying. I think that until we'll have structuredAttrs we won't be able to do much.
