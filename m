From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam segfaults on specific hardware (though it works under Fedora)
Date: Mon, 21 Sep 2020 09:22:35 +0000
Message-ID: <98362.c696000588@nixpkgs.nixlore.dev>
In-Reply-To: <98362@nixpkgs.nixlore.dev>
References: <98362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98362#issuecomment-696000588
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if these libGL errors are caused by all other X errors:
```
X Error of failed request:  GLXBadContext
Major opcode of failed request:  152
Serial number of failed request:  164
xerror_handler: X failed, continuing
libGL error: failed to create drawable
libGL error: failed to create drawable
```
