From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Tue, 08 Dec 2020 12:26:17 +0000
Message-ID: <105987.c740589701@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-740589701
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c I'm not familiar with the details, but if it's an XOR situation then at least let the user choose.

This how the version in master is believed to work now after some fixes, with choice being driven by empty/non-empty extension list, and with an option to enforce the lack of extensions in the former case.
