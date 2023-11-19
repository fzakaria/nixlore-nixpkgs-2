From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Sun, 19 Nov 2023 22:40:28 +0000
Message-ID: <239349.c1818000946@nixpkgs.nixlore.dev>
In-Reply-To: <239349@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#issuecomment-1818000946
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the docs at https://github.com/fablabnbg/inkscape-silhouette/blob/main/USERGUIDE.md , I don't see the "Extention > Render > Silhouette Regmarks" option - is that a problem with the packaging or an upstream problem?

Sorry for the delayed response here. The answer is neither. The "Silhouette Regmarks" option was added in https://github.com/fablabnbg/inkscape-silhouette/commit/140400e2b61c600abea539188c5649dea0de5d24#diff-bbada293bbff7deda32bb6e7e2574e6e26b15185f5dcb1ac8ba02ea090bbac06, which did not land in 1.28 (and there has not been a newer release yet at time of writing (2023-11-19)).
