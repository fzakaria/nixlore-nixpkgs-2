From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code override for package broken on MacOS
Date: Tue, 08 Jun 2021 22:06:51 +0000
Message-ID: <126272.c857206384@nixpkgs.nixlore.dev>
In-Reply-To: <126272@nixpkgs.nixlore.dev>
References: <126272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126272#issuecomment-857206384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like we need more than just `executableName` to describe the desired command in output, but something more like `originalName` and `installedName`.

That way we can have `code`, `codium`, `code-insiders`, and `codium-insiders`.
