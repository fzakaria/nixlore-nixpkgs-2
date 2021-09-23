From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: updateScript GitHub API requests cap can lead to silent failures on r-ryantm upgrade attempts
Date: Thu, 23 Sep 2021 15:23:43 +0000
Message-ID: <139169.c925917690@nixpkgs.nixlore.dev>
In-Reply-To: <139169@nixpkgs.nixlore.dev>
References: <139169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139169#issuecomment-925917690
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we use a netrc file? Updating every update script does not sound like fun.

Great idea. But `curl` by default does not enable `netrc` (`-n` flag).
https://everything.curl.dev/usingcurl/netrc
