From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-export-templates: strip export template file
Date: Sat, 17 Sep 2022 19:45:00 +0000
Message-ID: <170472.c1250130415@nixpkgs.nixlore.dev>
In-Reply-To: <170472@nixpkgs.nixlore.dev>
References: <170472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170472#issuecomment-1250130415
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-09-17 21:14:01)
> @winterqt requested changes on this pull request.
> I think setting `stripAllList = (oldAttrs.stripAllList or [ ]) ++ [
> "share/godot/templates" ]` would produce the same result.

I didn't know about this attribute; it's replaced and amended!
