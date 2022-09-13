From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash not found when running nextflow project in NixOs
Date: Tue, 13 Sep 2022 19:22:11 +0000
Message-ID: <188221.c1245857868@nixpkgs.nixlore.dev>
In-Reply-To: <188221@nixpkgs.nixlore.dev>
References: <188221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188221#issuecomment-1245857868
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IllustratedMan-code Unless I'm mistaken, the current version does package bash as coreutils inside the $PATH but nextflow really wants `/bin/bash` as a hard-code path.

@Emiller88 Your solution worked for me but I wanted to discuss a more flexible solution if possible.
