From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: Add clipboard managers as runtime deps
Date: Wed, 13 Oct 2021 11:05:59 +0000
Message-ID: <141466.c942185842@nixpkgs.nixlore.dev>
In-Reply-To: <141466@nixpkgs.nixlore.dev>
References: <141466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141466#issuecomment-942185842
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, the ranger modus operandi is to use things when available and not crash when they're not. So these aren't hard dependencies. Ranger has tons of soft-dependencies like this and I'm not sure including them as buildInputs is a great idea. Let's at least put them behind flags or something like vim_configurable. Ranger will be switching to OSC 52 for clipboard handling in the next release probably so these clipboard utilities will soon be less important.
