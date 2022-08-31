From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: 0.11.1 -> 0.11.2
Date: Wed, 31 Aug 2022 14:19:47 +0000
Message-ID: <188903.r1091974321@nixpkgs.nixlore.dev>
In-Reply-To: <188903@nixpkgs.nixlore.dev>
References: <188903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188903#pullrequestreview-1091974321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

NEWS and commit summaries in the commit log look okay.

We might be able to drop libtool dependency used for ltdl thanks to https://github.com/brailcom/speechd/pull/756. @aakropotkin, do you know if there are any benefits of ltdl over dl from glibc?

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
