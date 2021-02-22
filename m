From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Mon, 22 Feb 2021 09:35:03 +0000
Message-ID: <111643.c783236182@nixpkgs.nixlore.dev>
In-Reply-To: <111643@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#issuecomment-783236182
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally instead of the magic delays you would use a shorter delay and loop until the condition is satisfied. This way it won't waste too long waiting and you can have a higher timeout to avoid flake failures. For things that are expected to be "instant" like opening the find menu 1s delay is probably fine.

Yes, I tried to do that, but OCR seems to fail for some smaller texts, and so I couldn't have it for every stage. 

>     * It appears that you are skipping by some sort of tutorial. It would be nice to add some comments about doing this.

Yes, I was going to add that. Right now it's still WIP, so I marked as draft. I'll ping you again when it's presentable. Thanks so far!

> And ideally some easier way to bypass it that won't break if the number of screens of the tutorial changes. However if that isn't possible that is fine.

That would be ideal. I couldn't find such an option yet though. I'll try whether I can give it a custom `*.ini` file that achieves that.

>     * A graphical application and screenshotting the PDF seems like overkill. Maybe just check that the file exists and is a PDF? Maybe using `pdfgrep` if you think it is useful to search for a string or two.

`pdfgrep` would make sense, I'll try.
