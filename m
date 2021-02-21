From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Sun, 21 Feb 2021 04:57:26 +0000
Message-ID: <113682.c782797280@nixpkgs.nixlore.dev>
In-Reply-To: <113682@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#issuecomment-782797280
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bmilanov sorry, I misread your suggestion. I didn't notice that you only changed the source file to what I actually used when extracting rules. I've updated the PR to extract rules into `udev-rules` file, and install it under whatever name is mentioned in stderr.
