From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Fri, 02 Jun 2023 01:10:32 +0000
Message-ID: <235481.c1572983571@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#issuecomment-1572983571
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think best is to just add an `enableOpencv` parameter to the package to optionally enable it for any downstream consumers that may theoretically need it

As I mentioned in Matrix a week or so ago, I'm pretty sure there are no downstream consumers in nixpkgs and most distros have it disabled or in a separate package (with no reverse deps for all distros that did separate it)

Thank you for this!
