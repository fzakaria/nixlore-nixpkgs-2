From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.1.3 -> 16.3.0
Date: Fri, 25 Aug 2023 14:58:40 +0000
Message-ID: <245517.c1693502671@nixpkgs.nixlore.dev>
In-Reply-To: <245517@nixpkgs.nixlore.dev>
References: <245517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245517#issuecomment-1693502671
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently all users who created or upgraded their GitLab via versions 15.11.0 - 15.11.2 will run into the aforementioned issue. Their solution will be to [just let the user clean up the mess](https://gitlab.com/gitlab-org/gitlab/-/blob/cf2fb5b9f13dce65260f49dd5f40a2d9eb02abf1/doc/update/versions/gitlab_16_changes.md#undefined-column-error-upgrading-to-162-or-later).

Unsure how to proceed with this. Maybe add a warning informing possible affected users to apply the suggested migrations manually and mark this PR as ready again?
