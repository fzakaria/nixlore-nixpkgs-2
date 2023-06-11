From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.3.0 -> 11.4.0
Date: Sun, 11 Jun 2023 06:53:31 +0000
Message-ID: <235728.c1586044209@nixpkgs.nixlore.dev>
In-Reply-To: <235728@nixpkgs.nixlore.dev>
References: <235728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235728#issuecomment-1586044209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I don't think this is a big rebuild, so targeting master will make things easier &ndash; in particular, ofBorg builds.  (I cancelled that due to currently containing some other commits from `master..staging`.)
- on (x86_64-)darwin I still see lots of
  ```
  Reversed (or previously applied) patch detected!  Assume -R?
  ```
