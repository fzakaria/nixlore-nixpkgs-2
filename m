From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpoller: 2.3.1 -> 2.4.1
Date: Fri, 09 Dec 2022 20:57:30 +0000
Message-ID: <205246.c1344773855@nixpkgs.nixlore.dev>
In-Reply-To: <205246@nixpkgs.nixlore.dev>
References: <205246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205246#issuecomment-1344773855
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, seems like behavior changed a bit in a new version, and it's not listening on the port if no controllers were available. I'll dig deeper and fix the test.
