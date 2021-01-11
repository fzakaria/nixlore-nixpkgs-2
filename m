From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove ufraw and the gimp plugin
Date: Mon, 11 Jan 2021 14:31:14 +0000
Message-ID: <108993.c757988146@nixpkgs.nixlore.dev>
In-Reply-To: <108993@nixpkgs.nixlore.dev>
References: <108993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108993#issuecomment-757988146
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you're right. The main functionality seems to fail. On only tested with:

`nufraw-batch --size 10 --out-type=png --noexif --output=preview.png --embedded-image P1250767.RW2`

That works unless you're removing that `--embedded-image` flag. I guess when it's processing the raw footage the segmentation fault occurs.
