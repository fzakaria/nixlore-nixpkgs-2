From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Suggestion/Discussion: Delegate Desktop-Manager to Home-Manager
Date: Sat, 25 Sep 2021 09:55:38 +0000
Message-ID: <139410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139410
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a common need/use-case if a (especially new user) would like to setup the desktop-environment with home-manager. I found [this](https://discourse.nixos.org/t/opening-i3-from-home-manager-automatically/4849/8) solution from @rycee which still works really fine but I thought if it is the best solution as the used option is internal for user-understanding and maintenance reasons.

So my Idea is to implement options in the NixOS-module system and in home-manager to delegate the handling to home-manager/run the home-manager xsession without the user have to maintain the necessary code. So in case something changes internal we could just update the options related code.

Before trying to make a PR I wanted to know your opinions on it? Did I missed something? :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139410
