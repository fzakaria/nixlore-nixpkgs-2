From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Tue, 14 Sep 2021 18:55:02 +0000
Message-ID: <137707.c919428507@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-919428507
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Unfortunately it doesn't seem to work anymore. I suppose there is a difference in ABI between stdlibc++ from `gcc6` and `gcc10`.

Also I looked at Apache Beam and it doesn't seem like there is a ticket/PR on JIRA or GitHub to support pyarrow 5.0. The previous bump was trivial though: https://github.com/apache/beam/commit/d40abe7d3349aae39a9dcf2cc907d01844391409
