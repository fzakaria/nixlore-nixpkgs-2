From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Mon, 26 Jul 2021 21:01:20 +0000
Message-ID: <119638.r715276967@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#pullrequestreview-715276967
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, mostly.

First of all, thanks a lot for your hard work on this!

To get this  merged, the following things should be done:
* please write some documentation about how this works (and that apps have to be enabled by an administrator before being able to use them) into `nixos/modules/services/web-apps/nextcloud.xml`. If you need help with docbook, just ping me! :) 
* Please fix the remaining review-notes.
* Please squash the commits into logical junks and make sure that the commit-messages adhere our contribution-guidelines. Also, please remove my GH handle from the messages as these cause unnecessary notifications for me whenever someone pushes them (or rebases a branch).
