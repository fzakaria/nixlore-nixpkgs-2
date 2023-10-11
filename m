From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Wed, 11 Oct 2023 09:39:18 +0000
Message-ID: <259435.c1757272584@nixpkgs.nixlore.dev>
In-Reply-To: <259435@nixpkgs.nixlore.dev>
References: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435#issuecomment-1757272584
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue as reported (file ownership is wrong) can be closed as that is expected behaviour, right?

I still think most users would expect to be able to grant file permissions to the user agenetmanager runs as, so at the very least they should be warned in the documentation (IDK where... maybe `services.prometheus.alertmanager.enable`?).

As for whether to implement some kind of support for this use case (which I assume is not that uncommon?) or classify this as invalid/wontfix (*)... that's your choice, obviously :)

(*) unfortunately I don't think I know enough nix to be of help yet, so volunteering to provide a PR is not an option
