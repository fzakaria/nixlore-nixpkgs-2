From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Mon, 09 Oct 2023 07:57:13 +0000
Message-ID: <208121.c1752510316@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1752510316
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to understand why we drop the permissions in the first place. If we have a dedicated user `syncoid` for replication, how does dropping permissions help security? What are the use cases that would lead so some problems if we keep the permissions?

I have not found the rational for dropping the permissions in the PR https://github.com/NixOS/nixpkgs/pull/131118 that introduced it.
