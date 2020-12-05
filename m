From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octoprint: 1.4.2 -> 1.5.1
Date: Sat, 05 Dec 2020 09:35:16 +0000
Message-ID: <105913.c739152553@nixpkgs.nixlore.dev>
In-Reply-To: <105913@nixpkgs.nixlore.dev>
References: <105913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105913#issuecomment-739152553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105913` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- appdaemon
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- rss2email

  23 packages built:

- calibre (calibre-py3)
- canto-curses
- canto-daemon
- flexget
- foxtrotgps
- gpodder
- greg
- kmymoney
- octoprint
- pubs
- python37Packages.feedparser
- python37Packages.sgmllib3k
- python37Packages.weboob
- python38Packages.feedparser
- python38Packages.sgmllib3k
- python38Packages.weboob
- python39Packages.feedparser
- python39Packages.sgmllib3k
- python39Packages.weboob
- sabnzbd
- tartube
- tribler
- ytcc
```
  Processing ./appdaemon-4.0.5-py3-none-any.whl                                                                                                                                               Requirement already satisfied: azure-mgmt-compute in /nix/store/kbdfq67n5ps0al63f0g6msh54qvv6bfd-python3.8-azure-mgmt-compute-18.0.0/lib/python3.8/site-packages (from appdaemon==4.0.5) (18.0.0)                                                                                                                                                                                       Requirement already satisfied: azure-mgmt-storage in /nix/store/f34q1nkzxayajn51aigs5xg26awmwska-python3.8-azure-mgmt-storage-16.0.0/lib/python3.8/site-packages (from appdaemon==4.0.5) (16.0.0)                                                                                                                                                                                       ERROR: Could not find a version that satisfies the requirement feedparser==5.2.1 (from appdaemon==4.0.5) (from versions: none)                                                              ERROR: No matching distribution found for feedparser==5.2.1 (from appdaemon==4.0.5)                                                                                                       building of '/nix/store/075zmq7h2mmq3n9310j6qlia0va9brr8-rss2email-3.12.2.drv' timed out after 600 seconds of silence
```
Please disable the tests and add pythonImportsCheck.
```
rss2email.log
174:Ran 0 tests in 0.000s

canto-curses.log
213:Ran 0 tests in 0.000s

greg.log
133:Ran 0 tests in 0.000s

canto-daemon.log
202:Ran 0 tests in 0.000s
```
