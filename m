From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove the deprecated 'copy_file_from_host' from the manual
Date: Sun, 31 May 2020 13:07:25 +0000
Message-ID: <89238.c636469178@nixpkgs.nixlore.dev>
In-Reply-To: <89238@nixpkgs.nixlore.dev>
References: <89238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89238#issuecomment-636469178
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @tomfitzhenry, thank you! This is good becasue the obsolete documentation was of course a bit misleading/confusing.

This is fine for merging but it might be more helpful for readers if the comment was refreshed to mention the correct existing function [`copy_from_host`](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test-driver.py#L584). Can i ask you to do that please?
