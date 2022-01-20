From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorestic: 1.5.0 -> 1.5.1
Date: Thu, 20 Jan 2022 04:42:52 +0000
Message-ID: <154374.c1017115542@nixpkgs.nixlore.dev>
In-Reply-To: <154374@nixpkgs.nixlore.dev>
References: <154374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154374#issuecomment-1017115542
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me

Changed

- use official docker image instead of installing rclone every time docker is used.
- docker docs

Fixed

- lock file not always next to the config file.
- update / install bugs.
- lock docker image tag to the current autorestic version
- better error logging
