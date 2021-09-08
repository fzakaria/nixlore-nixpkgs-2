From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost171: remove
Date: Wed, 08 Sep 2021 01:32:33 +0000
Message-ID: <134930.c914783804@nixpkgs.nixlore.dev>
In-Reply-To: <134930@nixpkgs.nixlore.dev>
References: <134930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134930#issuecomment-914783804
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy My use-case is compiling ROS (both the commonly-used public packages and a significant corpus of proprietary ones), for which the supported versions of core dependencies are baselined to Ubuntu LTS selections:

https://www.ros.org/reps/rep-0003.html#noetic-ninjemys-may-2020-may-2025

In theory those are the minimums, and often the latest has to be supported in source anyway in order to keep everything compiling under Homebrew. So far 1.72 and 1.73 appear to be an okay substitute, but the 1.69 default definitely wasn't— I got various compilation issues with it before switching to 1.71. Generally speaking, Boost happily breaks compatibility in subtle ways between minor versions, so overall I'm very appreciative of nixpkgs keeping multiple recent versions available!
