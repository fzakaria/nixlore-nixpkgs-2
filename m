From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket CS
Date: Sun, 14 Feb 2021 14:59:52 +0000
Message-ID: <102704.c778789684@nixpkgs.nixlore.dev>
In-Reply-To: <102704@nixpkgs.nixlore.dev>
References: <102704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102704#issuecomment-778789684
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I'd have a stab at a pull request for bumping to 8.0. It's still compiling, but right now it's looking good. I just had to bump the version number, correct the checksum and fix some hardcoded `/bin/cp` paths and their like. I'll report back when I know more!

Update: There were no further problems. Upstream took care of everything :-) I confirm that I got a working drracket 8.0. Test for yourself here: https://agdapad.quasicoherent.io/#LetsCelebrate
