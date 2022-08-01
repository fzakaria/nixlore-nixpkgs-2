From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-tools: fix build
Date: Mon, 01 Aug 2022 16:23:07 +0000
Message-ID: <184326.c1201424063@nixpkgs.nixlore.dev>
In-Reply-To: <184326@nixpkgs.nixlore.dev>
References: <184326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184326#issuecomment-1201424063
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for addressing it, it seems super specific and I'd never have figured it out.

At a first glance, it seems that nixpkgs is building a wheel, whereas pip-tools' CI doesn't seem to be doing so. I wonder if this is what causes the failure on one side but not on the other.
