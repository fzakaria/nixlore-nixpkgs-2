From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.sr.hut archive hashes have changed
Date: Wed, 10 Mar 2021 20:40:54 +0000
Message-ID: <115397.c796068106@nixpkgs.nixlore.dev>
In-Reply-To: <115397@nixpkgs.nixlore.dev>
References: <115397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115397#issuecomment-796068106
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien oh, my bad, I didn't read your comment carefully enough :o I thought you've meant `zip` vs. `.tar.gz` (which didn't make much sense) but realized now that it was `fetchzip` vs. `fetchurl`. :+1: for that then :)

~~@symphorien not sure if we should have this discussion here as this seems like a general issue. AFAIK most fetchers (e.g. for GitHub and GitLab) download the .tar.gz archives instead of .zip (though at least fetchFromGitHub extracts the archive so it doesn't really matter). Anyway, #102225 will extract the archives too so that should be fine as well :)~~
