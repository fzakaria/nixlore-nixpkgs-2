From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php --ini has unexpected output when built with xml extension
Date: Tue, 09 Jun 2020 19:26:48 +0000
Message-ID: <89913.c641522765@nixpkgs.nixlore.dev>
In-Reply-To: <89913@nixpkgs.nixlore.dev>
References: <89913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89913#issuecomment-641522765
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Well, mainly because it doesn't really have a way of knowing what extensions are built into PHP right now - we would need to expose that from the PHP derivation somehow, but it's probably not worth the effort, since this only is a warning and can be easily solved by disabling the `xml` extension until we can build PHP without it.
