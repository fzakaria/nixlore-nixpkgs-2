From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] action-validator: init at 0.5.3
Date: Tue, 10 Oct 2023 16:32:47 +0000
Message-ID: <260217.c1755803753@nixpkgs.nixlore.dev>
In-Reply-To: <260217@nixpkgs.nixlore.dev>
References: <260217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260217#issuecomment-1755803753
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like they don't hard-code version in the src, would be cool to patch it:

Patching the `Cargo.toml` file to "fix" the version is causing the build to fail. I could probably fix this in some way but I think any way I fix it it will probably be really hacky.
