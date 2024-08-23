From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Fri, 23 Aug 2024 18:05:24 +0000
Message-ID: <169143.c2307568105@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-2307568105
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, maybe I wasn't clear. I meant through something like `sway-session.target` for each compositor, ie - creating `hyprland-session.target` for hyprland, `river-session.target` for river, etc. I think what I said could be misinterpreted as someone needing to start the `graphical-session.target` in their corresponding compositor's config which is not what I was referring to if so. I agree that that would be chaotic.
