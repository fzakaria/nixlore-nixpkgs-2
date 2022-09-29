From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: don't set rtp attribute
Date: Thu, 29 Sep 2022 14:44:35 +0000
Message-ID: <193529.c1262387382@nixpkgs.nixlore.dev>
In-Reply-To: <193529@nixpkgs.nixlore.dev>
References: <193529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193529#issuecomment-1262387382
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, I dont think anyone relies on the `rtp` attribute but maybe we could give a warning if someone tries to access it ? Also if anyone can do a nixpkgs-review on it, would be interesting (eventually I can do it). Let's wait 2/3 days to see if someone objects, afterwards I'll merge.
