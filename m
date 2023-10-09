From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Mon, 09 Oct 2023 20:18:03 +0000
Message-ID: <258834.c1753704210@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#issuecomment-1753704210
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm still not very happy with the interface, how about something like

- `formatBinary :: Int -> String`: Formats a number as binary
- `formatOctal :: Int -> String`: Formats a number as octal
- `formatHex :: Int -> String`: Formats a number as hexadecimal

Also `parseBinary`, `parseOctal`, etc.

But I guess much more importantly, can you show why we need all of these? We shouldn't add functions without use cases to `lib`.
