From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foomatic-db-engine missing database
Date: Thu, 08 Jun 2023 18:03:43 +0000
Message-ID: <236450.c1583108426@nixpkgs.nixlore.dev>
In-Reply-To: <236450@nixpkgs.nixlore.dev>
References: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450#issuecomment-1583108426
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the _Xerox Phaser 6125_ the printer that you need a ppd file for?

The XML file you found is also present in the `foomatic-db` package, but sadly it does not yield any ppd files.

Although I don't understand the syntax of these XML files, from reading https://openprinting.org/printer/Xerox/Xerox-Phaser_6125 it appears this printer cannot be used with Linux ("Paperweight").

Sometimes, you might have a chance by using a ppd file of a "nearby" printer, e.g. Phaser 6120 or 6130.  Those printer do have ppd files, contained in the `foomatic-db-ppds` package.
