From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Fix missing getconf
Date: Tue, 06 Jun 2023 17:02:14 +0000
Message-ID: <236277.c1579141002@nixpkgs.nixlore.dev>
In-Reply-To: <236277@nixpkgs.nixlore.dev>
References: <236277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236277#issuecomment-1579141002
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is already handled by https://github.com/NixOS/nixpkgs/commit/75a7e0edea7095bf40c24c6afd2f4bfd4dba76ad in gem-config. Are you importing the gitlab package from another nixpkgs version?

Me and other people running a GitLab 16.x on NixOS unstable and NixOS 23.05 are not running into this issue. Please provide a config example that can reproduce the error.
