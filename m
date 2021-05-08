From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Increase startup timeout for imperative containers
Date: Sat, 08 May 2021 18:53:01 +0000
Message-ID: <122203.c835470489@nixpkgs.nixlore.dev>
In-Reply-To: <122203@nixpkgs.nixlore.dev>
References: <122203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122203#issuecomment-835470489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you put a services like hound which have a high startup time into a container, it usually fails to reach multi-user target within the timeout and the container gets killed. I think this might fix it.
