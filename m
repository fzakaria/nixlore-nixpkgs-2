From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Mon, 02 May 2022 21:36:31 +0000
Message-ID: <167025.c1115394008@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1115394008
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a lot of people are (probably) subscribed to this issue due to `@NixOS/nixpkgs-committers` being pinged, I'd prefer this issue to only have a minimal conversation.
This conversation should be about what issues may or should be blocking the release, issue-specific topics should be discussed in the respective issues/pull requests.

Now about some of these comments:
- #170897 is important because I don't know if the next update will be during the 22.05 cycle. This is not blocking imo because documentation can easily be backported or just referenced from the unstable manual
- #73404 is important and I think a fix should go into the release while not blocking the release since this is not a regression
- #169193 is important to flakes users. I'm not a flake user myself but from what I can gather from the issue, this should be backported in nix and not nixpkgs and is also a problem on 21.11 so not a regression
- I have no idea about the adwaita-icon-theme issue, me not caring about how consistent my icons look is a me-topic so the GNOME team should judge how critical the issue is
- The webkitgtk issue seems more severe and might be worth blocking the release (at least regarding more widely used tools), again the team should judge this. Some issues regarding this already seem to be resolved

This comment is my judgement on how blocking these issues are to the release. If you disagree with me, feel free to ping me in the respective issues to continue the discussion there rather than here.
Also, not being critical to the release does not mean I think these issues are not important. Something to consider is that we have a very well working backport wokflow now and some issues can be fixed during the release (like the documentation).
