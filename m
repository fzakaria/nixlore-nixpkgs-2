From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Tue, 08 Jun 2021 19:21:05 +0000
Message-ID: <125934.c857037429@nixpkgs.nixlore.dev>
In-Reply-To: <125934@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#issuecomment-857037429
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure this is the root cause of the issue. That's the only lead I have for now though.

After a few tests, it seems like we're OOMing with 256MB but are doing fine with 512. Another way to go if we're stuck with this OOM issue would be to increase the test VM memory through `virtualisation.memorySize = 512;`.
