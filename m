From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove the deprecated 'copy_file_from_host' from the manual
Date: Mon, 01 Jun 2020 08:08:11 +0000
Message-ID: <89238.c636684063@nixpkgs.nixlore.dev>
In-Reply-To: <89238@nixpkgs.nixlore.dev>
References: <89238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89238#issuecomment-636684063
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @tomfitzhenry, thank you! This is good becasue the obsolete documentation was of course a bit misleading/confusing.

Thanks for the review!

> This is fine for merging but it might be more helpful for readers if the comment was refreshed to mention the correct existing function copy_from_host. Can i ask you to do that please?

Ah, I wasn't aware of copy_from_host. I've checked that function, and it behaves the same way as copy_file_from_host, so I've just updated the doc string to use the correct function name.
