From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom xkb layouts with xkeyboard-config v2.33
Date: Fri, 26 Mar 2021 07:19:24 +0000
Message-ID: <117657.c807997731@nixpkgs.nixlore.dev>
In-Reply-To: <117657@nixpkgs.nixlore.dev>
References: <117657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117657#issuecomment-807997731
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it will work only if adding a single layout with a single `symbols` file: for multiple layouts or when adding keycodes we still need to recompile. It could be done opportunistically, though.
