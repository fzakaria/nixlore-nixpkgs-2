From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodiPackages.infotagger: init at 0.0.7
Date: Wed, 19 Apr 2023 10:35:46 +0000
Message-ID: <227041.c1514507536@nixpkgs.nixlore.dev>
In-Reply-To: <227041@nixpkgs.nixlore.dev>
References: <227041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227041#issuecomment-1514507536
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more cents:
- I think the automatic updater should scan for dependency changes, and fail if there are new or dependencies or if dependencies have been removed.
- This change was not caused by a dependency update of the YouTube addon, but by a change in base. (I think). The `infotagger` module seems to ensure some form of backwards compatibility.
