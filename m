From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.2.03 -> 6.2.04
Date: Sat, 22 Jan 2022 12:08:57 +0000
Message-ID: <153112.c1019221144@nixpkgs.nixlore.dev>
In-Reply-To: <153112@nixpkgs.nixlore.dev>
References: <153112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153112#issuecomment-1019221144
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launches, ping me for a revert if there are any regressions.


    TextGrid window on Mac: fix entering Japanese text with the Enter key.
    Praat now includes eSpeak 1.51, raising the number of supported languages from 100 to 130.
    Scripting: support for infile, outfile and folder fields in forms.
    Calling Praat from the command line: the switch --open now adds files to an already running instance of Praat; this was already the case on Windows, but it now works in the same way on the Mac and on Linux.
    Scripting on Mac: multiline text fields in forms have scroll bars and behave like other fields.
