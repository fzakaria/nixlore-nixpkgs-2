From: "mihnea-s" <mihnea-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redux: init at 1.2.2
Date: Sat, 05 Feb 2022 11:39:37 +0000
Message-ID: <156733.c1030606007@nixpkgs.nixlore.dev>
In-Reply-To: <156733@nixpkgs.nixlore.dev>
References: <156733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156733#issuecomment-1030606007
X-GitHub-Login: mihnea-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When running nixpkgs-review on this (so the default trail version), no binaries got installed. Only `vst2/RenoiseRedux.vst2` is there. Is that expected? I'm not that familair with the project, but from what i can tell from screenshots it looks like a gui program.

Yes, that is expected. VST Instruments aren't (usually) meant to be played on their own, instead they are packaged as shared objects (in this case vst2/RenoiseRedux.vst2/renoise_redux.so) which are loaded by DAWs to produce sound.

> Apologies for being a bit pedantic about this sweat_smile

No problem. Hope everything is good now :)
