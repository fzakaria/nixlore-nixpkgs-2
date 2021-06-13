From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Sun, 13 Jun 2021 12:54:12 +0000
Message-ID: <126599.c860206511@nixpkgs.nixlore.dev>
In-Reply-To: <126599@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#issuecomment-860206511
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c2ec2a9b419fa00dca8d4a289e4a26898c54e484 adds some custom patches to both opl3bankeditor and opn2bankeditor to devendor RtAudio & RtMidi. They're not as minimal as they could be because I sent them to upstream as an idea for how they can improve their build scripts. I'll give them a quick test on Darwin, if something fails and it looks too complex to fix then I'll just drop them again and we'll wait for upstream to fix it themselves.

Edit: Seems to work fine.
