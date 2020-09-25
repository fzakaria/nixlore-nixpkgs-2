From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 25 Sep 2020 11:25:40 +0000
Message-ID: <95369.c698876259@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-698876259
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second though:

This PR dropped the `justStaticExecutables` for hasura-graphql-engine. Probably it's just that? I didn‘t think about closure sizes at that time. Lesson learned.

If some could try that out, that would be great. Otherwise open an issue so we don‘t forget about it.
