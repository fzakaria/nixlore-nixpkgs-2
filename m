From: "avakhrenev" <avakhrenev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: 23.1.10 -> 23.1.11; fix build
Date: Wed, 31 May 2023 18:17:09 +0000
Message-ID: <235240.c1570698753@nixpkgs.nixlore.dev>
In-Reply-To: <235240@nixpkgs.nixlore.dev>
References: <235240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235240#issuecomment-1570698753
X-GitHub-Login: avakhrenev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
All the versions of external dependencies is specified in [cmake/oss.cmake.in](https://github.com/redpanda-data/redpanda/blob/dev/cmake/oss.cmake.in).
The last time when the build was broken, I've tried to fix it, but was stuck with a linking error I don't understand. I have "Fix build" item in my ToDo list since then =)

Will try to find time to fix the build this weekend.
