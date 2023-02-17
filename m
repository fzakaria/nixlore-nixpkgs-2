From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Fri, 17 Feb 2023 18:38:43 +0000
Message-ID: <102962.c1435083643@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1435083643
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thanks for the feedback. Perhaps `streamLayeredImage` should accept a `copyToRoot` (or similar) that doesn't perform a `symlinkJoin` or any other "magic", leaving the user to decide how they want to package the contents, whether by `symlinkJoin` or `buildEnv` or some other method. If I understand your previous comment correctly, you were also thinking along those lines (apart from the modules proposal).
