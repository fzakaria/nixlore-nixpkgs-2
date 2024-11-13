From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the correct JAVA_HOME value
Date: Wed, 13 Nov 2024 03:45:30 +0000
Message-ID: <142938.c2472312086@nixpkgs.nixlore.dev>
In-Reply-To: <142938@nixpkgs.nixlore.dev>
References: <142938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142938#issuecomment-2472312086
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If https://github.com/NixOS/nixpkgs/issues/23557 was fixed, we could simply change all `--set JAVA_HOME`s to `--set JAVA_HOME "$JAVA_HOME"`.
