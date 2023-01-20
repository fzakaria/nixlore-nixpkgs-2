From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord update check is not getting disabled on fresh installs
Date: Fri, 20 Jan 2023 13:43:36 +0000
Message-ID: <211197.c1398416422@nixpkgs.nixlore.dev>
In-Reply-To: <211197@nixpkgs.nixlore.dev>
References: <211197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211197#issuecomment-1398416422
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you misunderstood the discussion there. The wrapper has a simple catch all with a generic oneline error.

Discord though likes to fail when it can't write the config. Or in case of a symlink, likes to simply replace the link with a regular file.
