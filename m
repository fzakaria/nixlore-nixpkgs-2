From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: 1.15beta1 -> 1.15
Date: Wed, 12 Aug 2020 22:11:10 +0000
Message-ID: <95235.c673135761@nixpkgs.nixlore.dev>
In-Reply-To: <95235@nixpkgs.nixlore.dev>
References: <95235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95235#issuecomment-673135761
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@problame I encountered a similar thing on armv7l. The distinction seemed to be sandbox vs no-sandbox

armv7l builds and seems to function.

Should we keep/remove the procps dependency? Removing it on linux doesn't seem to break tests and removes lots of dependencies from the build closure.
