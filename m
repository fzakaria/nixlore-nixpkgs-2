From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Fri, 21 Aug 2020 14:26:52 +0000
Message-ID: <94881.c678319050@nixpkgs.nixlore.dev>
In-Reply-To: <94881@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#issuecomment-678319050
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to you for your careful review and advices.

As you suggested, I switched back to wrapping only the executable `mcom` for now, removed the EDITOR variable setting, removed the dependencies on less and nano and made the little formatting request. Let me know about anything else.
