From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.2.0 -> 1.5.0
Date: Fri, 13 Nov 2020 13:18:01 +0000
Message-ID: <103219.c726759592@nixpkgs.nixlore.dev>
In-Reply-To: <103219@nixpkgs.nixlore.dev>
References: <103219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103219#issuecomment-726759592
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Ping a person with access to this arch (x86_64-darwin): @SuperSandro2000 can you further debug this build for x86_64-darwin?
- Yes, you can update the package in this pull request. just squash the commits and update the message and title.
1.4.1 and 1.5.0 builds and runs on my local branch. If this is a problem with dasel on x86_64-darwin open a issue on the upstream project. But I think this is due to build dependency errors in nixpkgs on x86_64-darwin. You should also rebase your pull request to origin/master.
