From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment: add qt6 plugin prefix to profileRelativeSessionVariables
Date: Fri, 27 May 2022 13:14:40 +0000
Message-ID: <174904.r987494556@nixpkgs.nixlore.dev>
In-Reply-To: <174904@nixpkgs.nixlore.dev>
References: <174904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174904#pullrequestreview-987494556
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> We patched qt 5 to derive plugin paths from PATH for the same thing.

This was a horrible mistake that has caused nothing but pain. We should make sure that Qt 6 packages are pure.
