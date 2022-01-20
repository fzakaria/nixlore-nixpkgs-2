From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.teleport: remove
Date: Thu, 20 Jan 2022 22:51:44 +0000
Message-ID: <155959.c1017996743@nixpkgs.nixlore.dev>
In-Reply-To: <155959@nixpkgs.nixlore.dev>
References: <155959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155959#issuecomment-1017996743
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~From what I see, the provider will remain due to the changes in https://github.com/NixOS/nixpkgs/pull/155477 ? If so, LGTM.~~

Scratch that, spoke without reading both PRs thoroughly. I assume this PR supersedes the `teleport` changes in #155477 . I understand the want to remove. Will check on the status of publishing this provider to a/the registry and will reintroduce if it becomes compatible. I'll probably maintain the legacy derivation for my personal usage for now.

For now, LGTM.
