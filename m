From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocr-a: init at 1.0
Date: Mon, 27 Sep 2021 15:27:19 +0000
Message-ID: <139592.c927984445@nixpkgs.nixlore.dev>
In-Reply-To: <139592@nixpkgs.nixlore.dev>
References: <139592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139592#issuecomment-927984445
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your source for the license? I couldn't find a mention of public domain on the sourceforge site.

Debian, whom I trust to be generally competent in licensing matters:
- Package page: https://packages.debian.org/sid/fonts-ocr-a
- Copyright file: https://metadata.ftp-master.debian.org/changelogs//main/f/fonts-ocr-a/fonts-ocr-a_1.0-10_copyright
- Introduced in this commit: https://salsa.debian.org/fonts-team/fonts-ocr-a/-/commit/5ebf4e782ac57c41204c36979c74516d6bfdaff5

I have to admit, I did look for the source of this myself, and was a little confused as to where this originated from. Having looked through the source files, the most I can find is that it's "a free font", as opposed to one requiring an expensive license.

If we don't trust Debian's judgement here, we can always try contacting the author directly. Thoughts?
