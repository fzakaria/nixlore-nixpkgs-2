From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list: add a GDPR note, avoid unnecessary data collection
Date: Fri, 17 Jul 2020 15:43:42 +0000
Message-ID: <93343.c660179075@nixpkgs.nixlore.dev>
In-Reply-To: <93343@nixpkgs.nixlore.dev>
References: <93343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93343#issuecomment-660179075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added a commit that removes the field, quoting your reply anonymously. If you are okay with that of course.

Well, it probably doesn’t make much sense to include a commit that adds a pronoun field, and another that immediately drops it. So probably you should just drop those commits.

> A second commit adds a note concerning GDPR.

Technically I believe GDPR has an exception for data that would be difficult-to-impossible to remove, which I have seen theorised could include git. (IANAL.) I think bringing the law into it is probably unnecessary anyway.

I think a note that just says that we should be wary about storing personal information in Nixpkgs, and be mindful that git makes it easy to see changes in data, and near-impossible to ever remove it, would cover it just as well without risking tempting people into armchair lawyering.
