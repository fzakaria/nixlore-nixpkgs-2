From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: option to enable speech synthesis
Date: Tue, 31 Jan 2023 09:31:22 +0000
Message-ID: <210453.c1410035331@nixpkgs.nixlore.dev>
In-Reply-To: <210453@nixpkgs.nixlore.dev>
References: <210453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210453#issuecomment-1410035331
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 
> Did you test whether speech synthesis worked?

Yes, I replaced nixpkgs with my fork and enabled speech synthesis with `nixpkgs.config.firefox.speechSynthesisSupport = true;`, launched Firefox and made sure it worked on https://mdn.github.io/dom-examples/web-speech-api/speak-easy-synthesis/.
