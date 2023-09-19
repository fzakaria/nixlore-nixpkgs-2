From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-fonts breaks emoji on swaywm
Date: Tue, 19 Sep 2023 13:18:53 +0000
Message-ID: <225541.c1725492152@nixpkgs.nixlore.dev>
In-Reply-To: <225541@nixpkgs.nixlore.dev>
References: <225541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225541#issuecomment-1725492152
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same situation here. Using different target font(s) than OP but the symptoms are the same: adding `google-fonts` to `fonts.packages` "removes" emojis from, in my case, mainly kitty and foot terminals and waybar modules on Hyprland (so still wlroots but not Sway exclusively). Removing `google-fonts` is enough to fix the problem.
