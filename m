From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 22:27:55 +0000
Message-ID: <94610.c691734299@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-691734299
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I've addressed some of the comments.

Still a bit of work to do here:
- ~base64/path attributes are broken~
- ~use `mkChangedOptionModule` as suggested~
- ~check if #96885 needs migration~

Hopefully I'll be able to pick those up sometime this coming week.
