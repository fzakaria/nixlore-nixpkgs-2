From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Thu, 08 Sep 2022 20:37:00 +0000
Message-ID: <190316.c1241208192@nixpkgs.nixlore.dev>
In-Reply-To: <190316@nixpkgs.nixlore.dev>
References: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316#issuecomment-1241208192
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce it on NixOS or Kubuntu, so I assume this is a guix specific issue - maybe rider runs in a mount namespace that doesn't have /bin/sh?
