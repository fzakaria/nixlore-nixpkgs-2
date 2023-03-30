From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: init at 1.48.9
Date: Thu, 30 Mar 2023 11:22:16 +0000
Message-ID: <223495.c1490130600@nixpkgs.nixlore.dev>
In-Reply-To: <223495@nixpkgs.nixlore.dev>
References: <223495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223495#issuecomment-1490130600
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @StepBroBD!

A possible follow-up, if you're interested:

1. Make your updater repo publish tags on new releases
2. Write an update script (`meta.updateScript`) that checks if a new tag is available and updates url/hash 

Not needed, but would allow anyone to update this pkg easily by just running the script and making a PR.
