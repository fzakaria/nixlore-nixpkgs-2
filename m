From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sat, 17 Sep 2022 14:01:32 +0000
Message-ID: <191171.c1250076972@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1250076972
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Before stating opinions this strong, please take a look at the diff again. It has been updated yesterday and there is no module system involved anymore. (I think your statement is also wrong w.r.t. to the old changes because there was no module system involved either unless `checkMeta == true`, but there's no need discussing it further since that idea is off the table for now)

**Edit:** I think I now understand what you are meaning. With "there is always the option to opt-out in cases where it matters for performance." I meant situations like "disable in OfBorg", not to control this setting per package. This would indeed not make sense.
