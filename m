From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Wed, 30 Aug 2023 18:49:27 +0000
Message-ID: <251811.c1699674703@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1699674703
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, steam will download that file, and either they or our sandboxing makes it read-only. So when it goes to delete the file, it's unable to do so and hard fails.
