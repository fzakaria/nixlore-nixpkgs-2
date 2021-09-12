From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: embeddedd browser not working with latest update
Date: Sun, 12 Sep 2021 04:30:46 +0000
Message-ID: <137279.c917549952@nixpkgs.nixlore.dev>
In-Reply-To: <137279@nixpkgs.nixlore.dev>
References: <137279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137279#issuecomment-917549952
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely what is going on is that it's picking up the nixpkgs's libpango, which is linked against libthai and harfbuzz.
