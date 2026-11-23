From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncmpcpp fails to display non latin symbols
Date: Mon, 23 Nov 2026 16:59:26 +0000
Message-ID: <154690.c7107982950@nixpkgs.nixlore.dev>
In-Reply-To: <154690@nixpkgs.nixlore.dev>
References: <154690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154690#issuecomment-7107982950
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case, someone finds themselves here: Set `fonts.packages = [ pkgs.unifont ];` and [you're fine](https://github.com/ncmpcpp/ncmpcpp/issues/403#issuecomment-7107929748). :)

Overriding `LOCALE_ARCHIVE` didn't change anything for me. Closing this since it's old and solved.
