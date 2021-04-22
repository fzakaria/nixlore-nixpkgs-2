From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard stops working for 50 minutes
Date: Thu, 22 Apr 2021 11:54:03 +0000
Message-ID: <118954.c824773930@nixpkgs.nixlore.dev>
In-Reply-To: <118954@nixpkgs.nixlore.dev>
References: <118954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118954#issuecomment-824773930
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some new insights:

When the issue happens and the input is not recognized, i still see it in evtest!

I also don't see a blinking cursor in Firefox textbox where i was just typing.

The issue with the file explorer not changing view seems reproducible when it happens, so might be caused by it. Don't really makes sense. When i try to move the window, it freezes shortly and then the typing issue is recovered.

This time i opened a new terminal window in which i couldn't type, but when i moved it, it froze shortly and the issue was gone.

So this seem to be a software issue.
