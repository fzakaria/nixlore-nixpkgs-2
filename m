From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace insync-portable 1.x with insync-headless 3.x
Date: Wed, 03 Feb 2021 23:00:51 +0000
Message-ID: <104515.c772885560@nixpkgs.nixlore.dev>
In-Reply-To: <104515@nixpkgs.nixlore.dev>
References: <104515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104515#issuecomment-772885560
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley Thanks for publishing this!
Sadly, it doesn't work for me. Running `insync start` and `insync show` does nothing. It does not even output an error message.

I also had a similar problem when packaging the headless variant and the only solution was to put it into FHS (because, as found out by a user in the insync forums, the insync binaries check their install location).
