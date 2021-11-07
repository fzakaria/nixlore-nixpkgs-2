From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass-secret-service doesn't build
Date: Sun, 07 Nov 2021 02:03:13 +0000
Message-ID: <144745.c962539089@nixpkgs.nixlore.dev>
In-Reply-To: <144745@nixpkgs.nixlore.dev>
References: <144745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144745#issuecomment-962539089
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pass-secret-service is not a dependency to any package so it shouldn't be causing issues with other packages

You must have pass-secret-service in your config and that's why it's freezing
EDIT: it freezes because the tests don't quit by themselves
