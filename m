From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add script for checking unstable version strings
Date: Tue, 04 Jul 2023 17:13:04 +0000
Message-ID: <241428.rc1252239893@nixpkgs.nixlore.dev>
In-Reply-To: <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
References: <241428@nixpkgs.nixlore.dev> <241428.patch.a3f7ac51b91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241428#discussion_r1252239893
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -224,6 +224,8 @@ There are a few naming guidelines:
>  
>  Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
>  
> +(Reviewers: you can often check that a package's unstable version is correct, or get a suggestion for what to use instead, by running `maintainers/scripts/check-unstable-version.sh $PR_NUMBER`. This script isn't foolproof; common sense and this manual take precedence.)

Please link to that file on GitHub, otherwise one has to do manual steps to find out details.
