From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm doesn't install themes in the right folder
Date: Thu, 22 Oct 2020 08:38:19 +0000
Message-ID: <98997.c714331266@nixpkgs.nixlore.dev>
In-Reply-To: <98997@nixpkgs.nixlore.dev>
References: <98997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98997#issuecomment-714331266
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to somehow group themes in nixpkgs under a common category, to make finding them easier? Part of the appeal of KDE's themes for me was just checking out the screenshots in the UI and installing a bunch to try them out. I don't mind defining them declaratively by just checking in nixpkgs for the name of a cool one I see, but since there's no standard naming scheme for them (like with kdeApplications.xxxx [although I also never understood why there are still stragglers outside of kdeApplications]) it's hard to impossible to find what all available themes there _are_ without finding one in the system settings first and manually checking for each of them through nix search.

EDIT: ah just found this: #70494 I still think there should be some kind of separation, even if only conceptual (i.e. encourage `theme-<name of theme>` naming or something similar) instead of functional
