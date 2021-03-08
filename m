From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.sr.hut archive hashes have changed
Date: Mon, 08 Mar 2021 12:56:36 +0000
Message-ID: <115397.c792737510@nixpkgs.nixlore.dev>
In-Reply-To: <115397@nixpkgs.nixlore.dev>
References: <115397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115397#issuecomment-792737510
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if there's a better process, please let me know :)

I think getting the new hashes with e.g. `nix-prefetch-url -A scdoc.src` should be enough (fetches securely via HTTPS and we should be able to trust sr.ht that the contents remain unchanged).

> Even better, you could add a fetchFromSourceHut function

+1, that seems like the best (long-term) solution.

**Edit:** And IMO we should keep using `.tar.gz` archives (e.g. because it's consistent with the GitHub and GitLab fetchers) and should indeed be fine now: https://todo.sr.ht/~sircmpwn/git.sr.ht/232#event-71523.
