From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Wed, 08 Feb 2023 17:11:02 +0000
Message-ID: <215170.c1422962527@nixpkgs.nixlore.dev>
In-Reply-To: <215170@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#issuecomment-1422962527
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about the `mimeTypes` option for the .desktop file.
`gio info <file>` says that `.nsd` files are `application/xml` but opening any XML file with Structorizer won't work. Structorizer's .nsd files contain XML with `xmlns:nsd="https://structorizer.fisch.lu" version="3.32-11">` which kind of specifies that it's a special XML file I guess but how do I tell my desktop that Structorizer can only open XML files with `xmlns:nsd="https://structorizer.fisch.lu"`, or just `.nsd` files?
