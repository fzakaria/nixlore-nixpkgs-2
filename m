From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper doesn't cross-compile to windows
Date: Tue, 19 Apr 2022 18:59:02 +0000
Message-ID: <120726.c1102983647@nixpkgs.nixlore.dev>
In-Reply-To: <120726@nixpkgs.nixlore.dev>
References: <120726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120726#issuecomment-1102983647
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nice to convert makeWrapper over to makeBinaryWrapper for the whole of nixpkgs at some point. I feel there's still _some_ discussion going on whether or not we want to do that for everything, but we probably want to since there's also other issues that are solved by makeBinaryWrapper (Darwin shebang issues).
