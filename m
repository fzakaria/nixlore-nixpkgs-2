From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to boot using builds made in the last week or so
Date: Thu, 14 Sep 2023 07:11:58 +0000
Message-ID: <255053.c1718887941@nixpkgs.nixlore.dev>
In-Reply-To: <255053@nixpkgs.nixlore.dev>
References: <255053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255053#issuecomment-1718887941
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced something similar on the 6.5.2 kernel, which would coincide with the 6.1.52 release from those dates.

(Though in my case there was a previous system crash / hard reset due to OOM kills)

Could you try the recent kernel updates? (6.1.53, currently in a merge request over at https://github.com/NixOS/nixpkgs/pull/254977)
