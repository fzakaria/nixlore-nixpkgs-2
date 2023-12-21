From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchFromGitHub, fix shellcheck hints
Date: Thu, 21 Dec 2023 16:26:06 +0000
Message-ID: <238836.c1866603166@nixpkgs.nixlore.dev>
In-Reply-To: <238836@nixpkgs.nixlore.dev>
References: <238836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238836#issuecomment-1866603166
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I feel like the complexity this adds to anyone wanting to use a fork that is not hosted on a central platform is not worth it. This breaks deployment for a large variety of forks, and the fediverse bubble is specifically known to prefer self-hosted solutions over centralized US based corporate deployments. The complexity argument is negligible too IMHO since a git repository is always a git repository no matter where it's hosted while GitHub is a specific vendor tie-in. Any other custom fetch script (GitLab, SourceHut, etc.) all support using the plain *fetchgit* too.
