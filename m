From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nss, nspr, nss_wrapper: cleanup, format
Date: Tue, 10 Aug 2021 12:22:57 +0000
Message-ID: <133360.c895983390@nixpkgs.nixlore.dev>
In-Reply-To: <133360@nixpkgs.nixlore.dev>
References: <133360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133360#issuecomment-895983390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Why) is this necessary?

So that lazy me can just format the files after editing with nixpkgs-fmt instead of manually fiddling with formatting. The diff is only so big because the files are in a very old formatting style which we no longer use.

Also it will always happen that bigger things change which make the blame a bit harder to read. You can always use ``--ignore-rev`` when researching to filter out a no-op commit.

> I think if you want to format all of nixpkgs, we should discuss that first.

This will be done eventually but until then I just format some files from time to time.
