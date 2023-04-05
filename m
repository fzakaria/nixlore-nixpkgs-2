From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] redmine: Update outstanding Gemfile to latest stable release
Date: Wed, 05 Apr 2023 22:20:11 +0000
Message-ID: <224028.c1498232297@nixpkgs.nixlore.dev>
In-Reply-To: <224028@nixpkgs.nixlore.dev>
References: <224028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224028#issuecomment-1498232297
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please indicate what security issue you're referring to with the security label.

I can't edit the text of the pull request, so I will just write it here. The Gemfile got updated with the 4.2.10 release, which also fixes security issues mentioned here https://www.redmine.org/projects/redmine/wiki/Changelog_4_2#4210-2023-03-05. However, while updating the Redmine to 4.2.10 in 13bfde1a80811ace038631fb95603733c57a7ad6, I forgot updating the Gemfile. Since I can't tell for sure what exactly fixes the issues and it comes with the 4.2.10 release, I added the security label.
