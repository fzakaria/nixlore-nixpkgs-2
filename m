From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnvBubblewrap: mount vulkan ICDs
Date: Sun, 27 Mar 2022 19:46:17 +0000
Message-ID: <135024.c1080006220@nixpkgs.nixlore.dev>
In-Reply-To: <135024@nixpkgs.nixlore.dev>
References: <135024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135024#issuecomment-1080006220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a follow up, our `buildFHSUserEnvBubblewrap`  (which steam uses) now uses `XDG_DATA_DIRS` to pass the share directory provided by NixOS's graphics installation path. This should no longer be an issue

Edit: Related PR #164206
